import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/design_system/bv_breakpoints.dart';
import '../../../core/design_system/bv_spacing.dart';
import '../../../l10n/l10n.dart';
import '../../media/application/media_providers.dart';
import '../domain/statistics_models.dart';
import 'recap_document.dart';
import 'recap_export.dart';
import 'recap_layout.dart';
import 'recap_preview.dart';
import 'recap_renderer.dart';

Future<void> showRecap(BuildContext context, LibraryStatistics stats) {
  final document = RecapDocument(stats, context.l10n);
  return showDialog<void>(
    context: context,
    builder: (_) => RecapDialog(document: document),
  );
}

class RecapDialog extends ConsumerStatefulWidget {
  const RecapDialog({
    required this.document,
    this.export = const RecapExport(),
    super.key,
  });
  final RecapDocument document;
  final RecapExport export;
  @override
  ConsumerState<RecapDialog> createState() => _RecapDialogState();
}

class _RecapDialogState extends ConsumerState<RecapDialog> {
  RecapFormat format = RecapFormat.horizontal;
  RecapLayout? layout;
  int page = 0;
  Uint8List? png;
  bool canShare = false;
  bool busy = false;
  String? message;
  String? error;
  int revision = 0;
  int get total => layout?.pages.length ?? 0;
  late final renderer = RecapRenderer((path) async {
    if (!mounted) return null;
    return ref.read(localMediaBytesProvider(path).future);
  });

  @override
  void initState() {
    super.initState();
    widget.export.canShare().then((value) {
      if (mounted) setState(() => canShare = value);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _preview(format);
    });
  }

  Future<void> _preview(RecapFormat next, [int index = 0]) async {
    if (busy) return;
    final current = ++revision;
    final l = context.l10n;
    setState(() {
      if (format != next) layout = null;
      format = next;
      page = index;
      png = null;
      error = message = null;
    });
    await Future<void>.delayed(Duration.zero);
    if (!mounted || current != revision) return;
    try {
      final plan = layout ??= RecapLayout(widget.document, format);
      final bytes = await renderer.render(plan, index);
      if (mounted && current == revision) setState(() => png = bytes);
    } on Exception catch (e) {
      if (mounted && current == revision) {
        setState(
          () =>
              error =
                  e is RecapDoesNotFit ? l.recapFitError : l.recapRenderError,
        );
      }
    }
  }

  Future<void> _export(RecapAction action) async {
    if (busy || png == null) return;
    final l = context.l10n;
    final all = action == RecapAction.saveAll || action == RecapAction.shareAll;
    setState(() {
      busy = true;
      message = null;
    });
    String? feedback;
    try {
      final result = await widget.export.run(action, all ? total : 1, (
        i,
      ) async {
        if (!mounted) throw Exception('Closed');
        final index = all ? i : page;
        if (all) setState(() => message = l.recapProgress(i + 1, total));
        final bytes =
            index == page ? png! : await renderer.render(layout!, index);
        return (
          name: format.filename(widget.document.year, index, total),
          bytes: bytes,
        );
      });
      feedback = switch (result) {
        RecapResult.saved => all ? l.recapSavedAll : l.recapSaved,
        RecapResult.copied => l.recapCopied,
        RecapResult.opened => l.recapOpened,
        RecapResult.cancelled => null,
      };
    } on InterruptedSave catch (e) {
      feedback = l.recapPartial(e.saved, total);
    } on Exception {
      feedback = switch (action) {
        RecapAction.copy => l.recapCopyError,
        RecapAction.share || RecapAction.shareAll => l.recapShareError,
        _ => l.recapSaveError,
      };
    } finally {
      if (mounted) {
        setState(() {
          busy = false;
          message = feedback;
        });
      }
    }
  }

  Future<void> _share() async {
    if (total == 1) return _export(RecapAction.share);
    final l = context.l10n;
    final action = await showDialog<RecapAction>(
      context: context,
      builder:
          (ctx) => SimpleDialog(
            title: Text(l.recapShare),
            children: [
              for (final item in [
                (RecapAction.share, l.recapCurrent),
                (RecapAction.shareAll, l.recapShareAll),
              ])
                SimpleDialogOption(
                  onPressed: () => Navigator.pop(ctx, item.$1),
                  child: Text(item.$2),
                ),
            ],
          ),
    );
    if (mounted && action != null) await _export(action);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !busy,
      child: LayoutBuilder(
        builder: (context, box) {
          final wide =
              box.maxWidth >= BvBreakpoints.mobile + 240 &&
              box.maxHeight >= 500;
          final body = Column(
            children: [
              _header(wide),
              const Divider(height: 1),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(BvSpacing.md),
                  child: LayoutBuilder(
                    builder: (ctx, inner) {
                      final selector = RecapFormats(
                        current: format,
                        wide: wide,
                        select: busy ? null : _preview,
                      );
                      final actions = _actions();
                      final preview = RecapPreview(
                        format: format,
                        bytes: png,
                        page: page,
                        total: total,
                        wide: wide,
                        titles:
                            layout?.pages[page]
                                .map((t) => t.game.title)
                                .join(', ') ??
                            '',
                        error: error,
                        onRetry: () => _preview(format, page),
                        move: busy ? null : (n) => _preview(format, n),
                      );
                      if (wide) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: preview),
                            const SizedBox(width: BvSpacing.lg),
                            SizedBox(
                              width: 244,
                              child: SingleChildScrollView(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [selector, actions],
                                ),
                              ),
                            ),
                          ],
                        );
                      }
                      final naturalHeight =
                          inner.maxWidth * format.height / format.width +
                          (total > 1 ? 48 : 0);
                      final height = naturalHeight.clamp(
                        190.0,
                        (inner.maxHeight - (total > 1 ? 305 : 245)).clamp(
                          260.0,
                          760.0,
                        ),
                      );
                      return SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            selector,
                            const SizedBox(height: BvSpacing.sm),
                            SizedBox(height: height, child: preview),
                            actions,
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          );
          return wide
              ? Dialog(
                insetPadding: const EdgeInsets.all(24),
                constraints: const BoxConstraints(
                  maxWidth: 1220,
                  maxHeight: 800,
                ),
                child: body,
              )
              : Dialog.fullscreen(child: body);
        },
      ),
    );
  }

  Widget _header(bool wide) {
    final l = context.l10n;
    final close = IconButton(
      tooltip: l.close,
      onPressed: busy ? null : () => Navigator.pop(context),
      icon: Icon(wide ? Icons.close : Icons.arrow_back),
    );
    return Padding(
      padding: EdgeInsets.fromLTRB(wide ? 20 : 4, 6, 8, 6),
      child: Row(
        children: [
          if (!wide) close,
          Expanded(
            child: Text(
              l.recapTitle(widget.document.year),
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          if (wide) close,
        ],
      ),
    );
  }

  Widget _actions() {
    final l = context.l10n;
    final shareFirst = widget.export.android && canShare;
    final enabled = !busy && png != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: BvSpacing.sm),
          child: Text(
            [
              l.recapGames(widget.document.games.length),
              if (total > 0) l.recapImages(total),
            ].join(' · '),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        for (final action in [
          if (shareFirst) RecapAction.share,
          RecapAction.save,
          if (total > 1) RecapAction.saveAll,
          if (widget.export.canCopy) RecapAction.copy,
          if (canShare && !shareFirst) RecapAction.share,
        ]) ...[
          Builder(
            builder: (_) {
              final label = Text(switch (action) {
                RecapAction.save => l.recapSave,
                RecapAction.saveAll => l.recapSaveAll,
                RecapAction.copy => l.recapCopy,
                _ => l.recapShare,
              }, textAlign: TextAlign.center);
              final trigger =
                  enabled
                      ? (action == RecapAction.share
                          ? _share
                          : () => _export(action))
                      : null;
              return action ==
                      (shareFirst ? RecapAction.share : RecapAction.save)
                  ? FilledButton(onPressed: trigger, child: label)
                  : OutlinedButton(onPressed: trigger, child: label);
            },
          ),
          const SizedBox(height: BvSpacing.xxs),
        ],
        if (busy) const LinearProgressIndicator(),
        if (message != null)
          Semantics(
            liveRegion: true,
            child: Text(message!, textAlign: TextAlign.center),
          ),
      ],
    );
  }
}
