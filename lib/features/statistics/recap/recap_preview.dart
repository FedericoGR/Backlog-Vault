import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../../core/design_system/bv_spacing.dart';
import '../../../core/design_system/bv_tokens.dart';
import '../../../l10n/l10n.dart';
import 'recap_document.dart';

class RecapPreview extends StatelessWidget {
  const RecapPreview({
    required this.format,
    required this.bytes,
    required this.page,
    required this.total,
    required this.wide,
    required this.titles,
    required this.error,
    required this.onRetry,
    required this.move,
    super.key,
  });
  final RecapFormat format;
  final Uint8List? bytes;
  final int page, total;
  final bool wide;
  final String titles;
  final String? error;
  final VoidCallback onRetry;
  final ValueChanged<int>? move;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final position = l.recapPage(page + 1, total);
    return Column(
      children: [
        if (wide) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l.recapPreview.toUpperCase(),
                style: Theme.of(context).textTheme.labelMedium,
              ),
              Text('${format.width} × ${format.height}'),
            ],
          ),
          const SizedBox(height: BvSpacing.sm),
        ],
        Expanded(
          child: ColoredBox(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: Center(
              child:
                  error != null
                      ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(error!, textAlign: TextAlign.center),
                          TextButton(onPressed: onRetry, child: Text(l.retry)),
                        ],
                      )
                      : bytes == null
                      ? CircularProgressIndicator(
                        semanticsLabel: l.recapGenerating,
                      )
                      : Image.memory(
                        bytes!,
                        fit: BoxFit.contain,
                        filterQuality: FilterQuality.medium,
                        semanticLabel:
                            '${l.recapPreview}, ${format.label(l)}, $position. $titles',
                      ),
            ),
          ),
        ),
        if (total > 1)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                tooltip: l.recapPrevious,
                onPressed:
                    move != null && page > 0 ? () => move!(page - 1) : null,
                icon: const Icon(Icons.chevron_left),
              ),
              Flexible(
                child: Semantics(
                  liveRegion: true,
                  child: Text(position, textAlign: TextAlign.center),
                ),
              ),
              IconButton(
                tooltip: l.recapNext,
                onPressed:
                    move != null && page + 1 < total
                        ? () => move!(page + 1)
                        : null,
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
      ],
    );
  }
}

class RecapFormats extends StatelessWidget {
  const RecapFormats({
    required this.current,
    required this.wide,
    required this.select,
    super.key,
  });
  final RecapFormat current;
  final bool wide;
  final ValueChanged<RecapFormat>? select;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    if (!wide &&
        MediaQuery.textScalerOf(context).scale(14) <= 17 &&
        MediaQuery.sizeOf(context).width >= 350) {
      return SegmentedButton<RecapFormat>(
        showSelectedIcon: false,
        segments: [
          for (final f in RecapFormat.values)
            ButtonSegment(value: f, label: Text(f.label(l)), tooltip: f.aspect),
        ],
        selected: {current},
        onSelectionChanged: select == null ? null : (s) => select!(s.single),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.recapFormat, style: theme.textTheme.titleMedium),
        for (final f in RecapFormat.values)
          Padding(
            padding: const EdgeInsets.only(top: BvSpacing.xs),
            child: Semantics(
              selected: current == f,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor:
                      current == f
                          ? theme.colorScheme.primary
                          : theme.colorScheme.onSurface,
                  side:
                      current == f
                          ? BorderSide(color: theme.colorScheme.primary)
                          : null,
                  backgroundColor:
                      current == f
                          ? theme.colorScheme.primaryContainer.withValues(
                            alpha: .28,
                          )
                          : null,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(BvRadii.sm),
                  ),
                ),
                onPressed: select == null ? null : () => select!(f),
                child: Row(
                  children: [
                    Icon(switch (f) {
                      RecapFormat.horizontal => Icons.crop_landscape,
                      RecapFormat.vertical => Icons.crop_portrait,
                      RecapFormat.story => Icons.phone_android,
                    }, size: 20),
                    const SizedBox(width: BvSpacing.sm),
                    Expanded(child: Text('${f.label(l)}\n${f.aspect}')),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
