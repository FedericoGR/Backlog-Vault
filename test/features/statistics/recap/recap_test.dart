import 'dart:io';
import 'dart:ui' as ui;

import 'package:backlog_vault/features/library/domain/library_game_row.dart';
import 'package:backlog_vault/features/statistics/application/library_statistics_calculator.dart';
import 'package:backlog_vault/features/statistics/recap/recap_document.dart';
import 'package:backlog_vault/features/statistics/recap/recap_layout.dart';
import 'package:backlog_vault/features/statistics/recap/recap_renderer.dart';
import 'package:backlog_vault/features/statistics/recap/recap_export.dart';
import 'package:backlog_vault/l10n/app_localizations_es.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

LibraryGameRow game(int i, {String? title, String? cover}) => LibraryGameRow(
  gameId: 'game-$i',
  libraryEntryId: 'entry-$i',
  title: title ?? 'Dawn $i',
  playedYear: 2026,
  isCompleted: i % 3 != 0,
  completedAt:
      i % 3 == 0 ? null : DateTime(2026, 12, 15).subtract(Duration(days: i)),
  personalRating: 3 + i % 3,
  hoursPlayed: 12 + i * .5,
  selectedCoverLocalPath: cover,
  type: 'game',
  platforms: const [],
  genres: const [],
  updatedAt: DateTime(2026),
);

RecapDocument document(List<LibraryGameRow> rows) => RecapDocument(
  const LibraryStatisticsCalculator().calculate(rows: rows, year: 2026),
  AppLocalizationsEs(),
);

Future<Uint8List> cover(int i, {int width = 320, int height = 480}) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  final hue = (i * 137.5 + 12) % 360;
  Color color(double light) => HSLColor.fromAHSL(1, hue, .48, light).toColor();
  canvas.drawColor(color(.38), BlendMode.src);
  canvas.drawCircle(
    Offset(width * (.3 + i % 4 * .13), height * .34),
    width * .28,
    Paint()..color = color(.76),
  );
  for (var layer = 0; layer < 3; layer++) {
    final base = height * (.56 + layer * .14);
    canvas.drawPath(
      Path()
        ..moveTo(0, base)
        ..lineTo(width * (.18 + (i + layer) % 4 * .2), base - height * .24)
        ..lineTo(width.toDouble(), base - height * .04)
        ..lineTo(width.toDouble(), height.toDouble())
        ..lineTo(0, height.toDouble())
        ..close(),
      Paint()..color = color(.28 - .07 * layer),
    );
  }
  final picture = recorder.endRecording();
  final image = await picture.toImage(width, height);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  picture.dispose();
  return Uint8List.sublistView(bytes!);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'snapshot preserves same-title games and omits notes and unknown ratings',
    () {
      final rows = [
        game(2, title: 'Dos'),
        game(1, title: 'Dos'),
        game(1, title: 'Duplicate'),
      ];
      final doc = document(rows);
      expect(doc.games.map((item) => item.title), ['Dos', 'Dos']);
      expect(doc.summary, contains('2 juegos'));
      expect(doc.summary, contains('25,5 h'));
      expect(doc.rating, '4,5');
      expect(() => doc.games.removeLast(), throwsUnsupportedError);
      final empty = document([]);
      expect(empty.rating, 'Sin datos');
      expect(empty.summary, contains('Sin datos'));
    },
  );
  test(
    'Android cancellation does not claim success or write to a raw path',
    () async {
      const channel = MethodChannel('backlog_vault/recap');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      final calls = <MethodCall>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        return null;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      final bytes = await cover(0);
      Future<PngPage> source(int i) async => (name: 'image.png', bytes: bytes);
      const output = _Android();
      expect(
        await output.run(RecapAction.save, 1, source),
        RecapResult.cancelled,
      );
      expect(calls.single.arguments['bytes'], bytes);
      expect(
        await output.run(RecapAction.saveAll, 3, source),
        RecapResult.cancelled,
      );
      expect(calls.map((c) => c.method), ['save', 'folder']);
    },
  );
  test('temporary cleanup never deletes a recent or unrelated file', () async {
    final root = await Directory.systemTemp.createTemp('recap-expiry-');
    addTearDown(() => root.delete(recursive: true));
    final batch = await root.createTemp('images-');
    final file =
        await File('${batch.path}/Backlog-Vault-Recap-2026-Story.png').create();
    final unrelated = await File('${root.path}/keep.txt').create();
    await RecapExport.cleanExpired(root);
    expect(await file.exists(), isTrue);
    expect(await unrelated.exists(), isTrue);
  });
  for (final format in RecapFormat.values) {
    test('$format covers every annual record, including page boundaries', () {
      final sample = RecapLayout(document(List.generate(100, game)), format);
      final capacity = sample.pages.first.length;
      for (final count in {
        0,
        1,
        2,
        5,
        18,
        50,
        100,
        500,
        capacity - 1,
        capacity,
        capacity + 1,
      }) {
        final doc = document(List.generate(count, game));
        final layout = RecapLayout(doc, format);
        final pages = layout.pages;
        if (count == 18 && format == RecapFormat.horizontal) {
          expect(pages, hasLength(1));
        }
        expect(
          pages.expand((p) => p).map((t) => t.game),
          orderedEquals(doc.games),
        );
        expect(
          pages.map((p) => p.length),
          RecapLayout(doc, format).pages.map((p) => p.length),
        );
        for (final page in pages) {
          expect(page, isNotEmpty);
          final boxes = <Rect>[];
          for (final tile in page) {
            expect(tile.frame.width, greaterThanOrEqualTo(180));
            expect(tile.frame.width / tile.frame.height, closeTo(2 / 3, .001));
            expect(tile.text.span.style!.fontSize, greaterThanOrEqualTo(27));
            expect(tile.text.span.toPlainText(), tile.game.title);
            expect(tile.caption.height, tile.text.measure());
            for (final box in [tile.frame, tile.caption]) {
              expect(box.left, greaterThanOrEqualTo(RecapLayout.margin));
              expect(box.top, greaterThanOrEqualTo(layout.top));
              expect(
                box.right,
                lessThanOrEqualTo(format.width - RecapLayout.margin),
              );
              expect(
                box.bottom,
                lessThanOrEqualTo(
                  format.height -
                      RecapLayout.margin -
                      (pages.length > 1 ? RecapLayout.footer : 0),
                ),
              );
              expect(boxes.any(box.overlaps), isFalse);
              boxes.add(box);
            }
          }
        }
      }
    });
    test(
      '$format measures international text and fails explicitly when impossible',
      () {
        final title = 'Aventura en el océano 星の海 — Édition ${'星' * 65}';
        final plan = RecapLayout(
          document([game(1, title: title), game(2)]),
          format,
        );
        expect(plan.pages.first.first.text.span.toPlainText(), title);
        expect(
          () => RecapLayout(document([game(0, title: 'X' * 20000)]), format),
          throwsA(isA<RecapDoesNotFit>()),
        );
      },
    );
    test(
      '$format encodes opaque PNG, letterboxes wide art and preserves missing slots',
      () async {
        final plan = RecapLayout(
          document([
            game(1, cover: 'ok'),
            game(2, cover: 'bad'),
            game(3),
            game(4, cover: 'missing'),
          ]),
          format,
        );
        final art = await cover(2, width: 300, height: 100);
        final renderer = RecapRenderer(
          (path) async => switch (path) {
            'ok' => art,
            'bad' => Uint8List(7),
            _ => null,
          },
        );
        final bytes = await renderer.render(plan, 0);
        expect(bytes.take(8), [137, 80, 78, 71, 13, 10, 26, 10]);
        final codec = await ui.instantiateImageCodec(bytes);
        final image = (await codec.getNextFrame()).image;
        expect((image.width, image.height), (format.width, format.height));
        final rgba = (await image.toByteData())!;
        int pixel(Offset pos) => rgba.getUint32(
          (pos.dy.floor() * format.width + pos.dx.floor()) * 4,
        );
        expect(pixel(Offset.zero), 0x0D0D0FFF);
        final frame =
            plan.pages.first.firstWhere((t) => t.game.cover == 'ok').frame;
        expect(pixel(frame.topCenter + const Offset(0, 12)), 0x242428FF);
        expect(pixel(frame.center), isNot(0x242428FF));
        var opaque = true;
        for (var i = 3; i < rgba.lengthInBytes; i += 4) {
          if (rgba.getUint8(i) != 255) {
            opaque = false;
            break;
          }
        }
        expect(opaque, isTrue);
        image.dispose();
        codec.dispose();
      },
    );
  }
  test(
    'save all writes sequentially, never clobbers and reports partial progress',
    () async {
      final dir = await Directory.systemTemp.createTemp('recap-test-');
      addTearDown(() => dir.delete(recursive: true));
      const output = RecapExport();
      final bytes = await cover(1);
      Future<PngPage> source(int n) async => (
        name: RecapFormat.story.filename(2026, n, 120),
        bytes: bytes,
      );
      final name = (await source(0)).name;
      expect(name, 'Backlog-Vault-Recap-2026-Story-001.png');
      final file = await RecapExport.writePng(
        '${dir.path}/$name.PNG',
        Uint8List(1),
      );
      await output.saveAll(dir.path, 2, source);
      expect(await file.length(), 1);
      expect(await dir.list().length, 3);
      await expectLater(
        output.saveAll(dir.path, 3, (i) async {
          if (i == 1) throw const FileSystemException();
          return source(i);
        }),
        throwsA(isA<InterruptedSave>().having((e) => e.saved, 'saved', 1)),
      );
      expect(await dir.list().length, 4);
    },
  );
  test(
    'native clipboard receives PNG bytes and share receives staged paths',
    () async {
      const channel = MethodChannel('backlog_vault/recap');
      final calls = <MethodCall>[];
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        return null;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      final bytes = await cover(0);
      Future<PngPage> source(int i) async => (name: '$i.png', bytes: bytes);
      const out = _Windows();
      expect(await out.run(RecapAction.copy, 1, source), RecapResult.copied);
      expect(calls.single.arguments, bytes);
      expect(
        await out.run(RecapAction.shareAll, 2, source),
        RecapResult.opened,
      );
      expect(calls.last.arguments, ['0.png', '1.png']);
    },
  );
}

class _Android extends RecapExport {
  const _Android();
  @override
  bool get android => true;
}

class _Windows extends RecapExport {
  const _Windows();
  @override
  bool get android => false;
  @override
  Future<List<String>> stage(int count, PageSource source) async => [
    for (var i = 0; i < count; i++) (await source(i)).name,
  ];
}
