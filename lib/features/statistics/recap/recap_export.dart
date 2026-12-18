import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

enum RecapAction { save, saveAll, copy, share, shareAll }

enum RecapResult { saved, copied, opened, cancelled }

typedef PngPage = ({String name, Uint8List bytes});
typedef PageSource = Future<PngPage> Function(int index);

class InterruptedSave implements Exception {
  const InterruptedSave(this.saved);
  final int saved;
}

/// The OS owns the destination on Android. Only Windows receives a filesystem path.
class RecapExport {
  const RecapExport();
  static const _channel = MethodChannel('backlog_vault/recap');

  bool get android => Platform.isAndroid;
  bool get canCopy => android || Platform.isWindows;
  Future<bool> canShare() async {
    if (!canCopy) return false;
    try {
      return await _channel.invokeMethod<bool>('canShare') ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  Future<RecapResult> run(
    RecapAction action,
    int count,
    PageSource source,
  ) async {
    switch (action) {
      case RecapAction.save:
        final page = await source(0);
        if (android) {
          final saved = await _channel.invokeMethod<bool>('save', {
            'name': page.name,
            'bytes': page.bytes,
          });
          return saved == true ? RecapResult.saved : RecapResult.cancelled;
        }
        final path = await FilePicker.saveFile(
          dialogTitle: 'Backlog Vault',
          fileName: page.name,
          type: FileType.custom,
          allowedExtensions: const ['png'],
          lockParentWindow: true,
        );
        if (path == null) return RecapResult.cancelled;
        await writePng(path, page.bytes);
        return RecapResult.saved;
      case RecapAction.saveAll:
        final folder =
            android
                ? await _channel.invokeMethod<String>('folder')
                : await FilePicker.getDirectoryPath(
                  dialogTitle: 'Backlog Vault',
                  lockParentWindow: true,
                );
        if (folder == null) return RecapResult.cancelled;
        await saveAll(folder, count, source);
        return RecapResult.saved;
      case RecapAction.copy:
        if (!android) {
          await _channel.invokeMethod<void>('copy', (await source(0)).bytes);
          return RecapResult.copied;
        }
        final paths = await stage(1, source);
        await _channel.invokeMethod<void>('copy', paths);
        return RecapResult.copied;
      case RecapAction.share:
      case RecapAction.shareAll:
        final paths = await stage(count, source);
        await _channel.invokeMethod<void>('share', paths);
        // Neither platform confirms delivery to a receiving app.
        return RecapResult.opened;
    }
  }

  Future<void> saveAll(String folder, int count, PageSource source) async {
    var saved = 0;
    try {
      while (saved < count) {
        final page = await source(saved);
        if (android) {
          await _channel.invokeMethod<void>('write', {
            'folder': folder,
            'name': page.name,
            'bytes': page.bytes,
          });
        } else {
          await writePng(
            '$folder${Platform.pathSeparator}${page.name}',
            page.bytes,
          );
        }
        saved++;
      }
    } on Exception catch (e, stack) {
      if (saved == 0) rethrow;
      Error.throwWithStackTrace(InterruptedSave(saved), stack);
    }
  }

  /// Reserve a new file, including when an extension was added after selection.
  static Future<File> writePng(String path, Uint8List bytes) async {
    final stem = path.replaceFirst(
      RegExp(r'(\.png)+$', caseSensitive: false),
      '',
    );
    for (var n = 1; ; n++) {
      final suffix = n == 1 ? '' : ' ($n)';
      final file = File('$stem$suffix.png');
      try {
        await file.create(exclusive: true);
      } on PathExistsException {
        continue;
      }
      try {
        return await file.writeAsBytes(bytes, flush: true);
      } on FileSystemException {
        try {
          await file.delete();
        } on FileSystemException {
          /* Leave an incomplete new file if locked. */
        }
        rethrow;
      }
    }
  }

  Future<List<String>> stage(int count, PageSource source) async {
    final cache = await getTemporaryDirectory();
    final root = Directory(
      '${cache.path}${Platform.pathSeparator}backlog-vault-recap',
    );
    await root.create(recursive: true);
    await cleanExpired(root);
    final batch = await root.createTemp('images-');
    final paths = <String>[];
    try {
      for (var i = 0; i < count; i++) {
        final page = await source(i);
        final file = await writePng(
          '${batch.path}${Platform.pathSeparator}${page.name}',
          page.bytes,
        );
        paths.add(file.path);
      }
      return paths;
    } on Exception {
      await batch.delete(recursive: true);
      rethrow;
    }
  }

  /// Receivers may open files long after the chooser has closed.
  static Future<void> cleanExpired(Directory root) async {
    final cutoff = DateTime.now().subtract(const Duration(days: 7));
    await for (final dir in root.list(followLinks: false)) {
      if (dir is! Directory ||
          !dir.uri.pathSegments
              .where((part) => part.isNotEmpty)
              .last
              .startsWith('images-')) {
        continue;
      }
      try {
        if (!(await dir.stat()).modified.isBefore(cutoff)) continue;
        await for (final entry in dir.list(followLinks: false)) {
          if (entry is File &&
              entry.path.endsWith('.png') &&
              entry.uri.pathSegments.last.startsWith('Backlog-Vault-Recap-')) {
            await entry.delete();
          }
        }
        if (await dir.list().isEmpty) await dir.delete();
      } on FileSystemException {
        // A receiver may still hold the file open. Retry on another export.
      }
    }
  }
}
