import 'dart:async';

import 'package:backlog_vault/app/theme/app_theme.dart';
import 'package:backlog_vault/features/statistics/recap/recap_dialog.dart';
import 'package:backlog_vault/features/statistics/recap/recap_export.dart';
import 'package:backlog_vault/features/statistics/recap/recap_preview.dart';
import 'package:backlog_vault/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'recap_test.dart' show game, document;

class _Output extends RecapExport {
  int calls = 0;
  PngPage? last;
  final pending = Completer<RecapResult>();
  @override
  bool get android => false;
  @override
  bool get canCopy => false;
  @override
  Future<bool> canShare() async => false;
  @override
  Future<RecapResult> run(
    RecapAction action,
    int count,
    PageSource source,
  ) async {
    calls++;
    last = await source(0);
    return pending.future;
  }
}

void main() {
  Future<void> open(
    WidgetTester tester,
    _Output output, {
    bool pathological = false,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1200, 780);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: buildBacklogVaultTheme(),
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: RecapDialog(
            document: document(
              pathological
                  ? [game(1, title: 'x' * 10000)]
                  : List.generate(25, game),
            ),
            export: output,
          ),
        ),
      ),
    );
    await tester.pump();
  }

  Future<void> ready(WidgetTester tester) async {
    // Canvas encoding completes on the raster thread, outside fake time.
    for (var i = 0; i < 100; i++) {
      await tester.pump(const Duration(milliseconds: 20));
      if (tester.widget<RecapPreview>(find.byType(RecapPreview)).bytes !=
          null) {
        return;
      }
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 30)),
      );
    }
    fail('PNG did not become available');
  }

  testWidgets(
    'latest format wins, resets page and exports exactly the displayed PNG',
    (tester) async {
      final output = _Output();
      await open(tester, output);
      await tester.tap(find.textContaining('Vertical'));
      await tester.pump();
      await tester.tap(find.textContaining('Story'));
      await ready(tester);
      expect(find.text('1080 × 1920'), findsOneWidget);
      expect(find.text('Copy image'), findsNothing);
      expect(find.text('Share'), findsNothing);
      await tester.tap(find.byTooltip('Next page'));
      await ready(tester);
      final preview = tester.widget<RecapPreview>(find.byType(RecapPreview));
      expect(preview.page, 1);
      await tester.tap(find.text('Save image'));
      await tester.pump();
      expect(output.last!.bytes, same(preview.bytes));
      expect(output.last!.name, endsWith('Story-02.png'));
      await tester.tap(find.text('Save image'));
      await tester.pump();
      expect(output.calls, 1);
      output.pending.complete(RecapResult.cancelled);
      await tester.pump();
      expect(find.text('Image saved'), findsNothing);
      expect(find.byType(LinearProgressIndicator), findsNothing);
      await tester.tap(find.textContaining('Horizontal'));
      await ready(tester);
      expect(tester.widget<RecapPreview>(find.byType(RecapPreview)).page, 0);
      tester.view.physicalSize = const Size(360, 610);
      await tester.pump();
      expect(find.text('Story'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets('impossible title disables export and reports the failure', (
    tester,
  ) async {
    final output = _Output();
    await open(tester, output, pathological: true);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.textContaining('does not fit'), findsOneWidget);
    await tester.tap(find.text('Save image'));
    expect(output.calls, 0);
  });
  for (final success in [true, false]) {
    testWidgets('save feedback follows the real result, success=$success', (
      tester,
    ) async {
      final output = _Output();
      await open(tester, output);
      await ready(tester);
      await tester.tap(find.text('Save image'));
      await tester.pump();
      if (success) {
        output.pending.complete(RecapResult.saved);
      } else {
        output.pending.completeError(Exception('private path'));
      }
      await tester.pump();
      expect(
        find.text(success ? 'Image saved' : 'Could not save the image.'),
        findsOneWidget,
      );
      expect(find.textContaining('private path'), findsNothing);
    });
  }
}
