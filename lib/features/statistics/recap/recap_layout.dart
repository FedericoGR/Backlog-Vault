import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/design_system/bv_tokens.dart';
import 'recap_document.dart';

class RecapDoesNotFit implements Exception {
  const RecapDoesNotFit();
}

/// Text is measured and painted at native PNG resolution.
class PosterText {
  const PosterText(this.span, this.width, {this.align = TextAlign.left});
  final TextSpan span;
  final double width;
  final TextAlign align;

  TextPainter _layout() => TextPainter(
    text: span,
    textDirection: TextDirection.ltr,
    textAlign: align,
    // Even the tallest canvas cannot hold 80 lines at the minimum font.
    maxLines: 80,
  )..layout(minWidth: width, maxWidth: width);

  double measure() {
    final painter = _layout();
    try {
      return painter.didExceedMaxLines ||
              painter.computeLineMetrics().any(
                (line) => line.width > width + 0.5,
              )
          ? double.infinity
          : painter.height;
    } finally {
      painter.dispose();
    }
  }

  void paint(Canvas canvas, Offset origin) {
    final painter = _layout();
    try {
      painter.paint(canvas, origin);
    } finally {
      painter.dispose();
    }
  }
}

typedef RecapTile =
    ({RecapGame game, Rect frame, Rect caption, PosterText text});
typedef RecapPage = List<RecapTile>;

class RecapLayout {
  RecapLayout._(
    this.format,
    this.heading,
    this.brand,
    this.metrics,
    this.top,
    this.pages,
  );

  static const margin = 40.0;
  static const footer = 46.0;
  final RecapFormat format;
  final PosterText heading;
  final PosterText brand;
  final PosterText metrics;
  final double top;
  final List<RecapPage> pages;

  factory RecapLayout(RecapDocument doc, RecapFormat format) {
    final width = format.width - 2 * margin;
    final wide = format == RecapFormat.horizontal;
    final heading = PosterText(
      TextSpan(
        style: TextStyle(
          fontSize: wide ? 58 : 52,
          fontWeight: FontWeight.bold,
          height: 1.1,
          color: BvColors.textPrimaryDark,
        ),
        children: [
          TextSpan(text: '${doc.year}'),
          const TextSpan(text: ' — ', style: TextStyle(color: BvColors.accent)),
          const TextSpan(text: 'RECAP'),
        ],
      ),
      width - 300,
    );
    final brand = PosterText(
      const TextSpan(
        text: 'Backlog Vault',
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          color: BvColors.textSecondaryDark,
        ),
      ),
      300,
      align: TextAlign.right,
    );
    final metrics = PosterText(
      TextSpan(
        style: TextStyle(
          fontSize: wide ? 34 : 32,
          height: 1.2,
          color: BvColors.textSecondaryDark,
        ),
        children: [
          TextSpan(text: '${doc.summary}  ·  '),
          const TextSpan(text: '★ ', style: TextStyle(color: BvColors.accent)),
          TextSpan(text: doc.rating),
        ],
      ),
      width,
    );
    final top =
        margin +
        math.max(heading.measure(), brand.measure() + 10) +
        10 +
        metrics.measure() +
        26;
    final area = Rect.fromLTWH(
      margin,
      top,
      width,
      format.height - margin - top,
    );
    if (area.height <= 0) throw const RecapDoesNotFit();
    final grid = _Grid(format, doc.games);
    final pages = <RecapPage>[];
    if (doc.games.isNotEmpty) {
      final single = grid.fit(0, area);
      if (single.length == doc.games.length) {
        pages.add(single);
      } else {
        final numbered = Rect.fromLTRB(
          area.left,
          area.top,
          area.right,
          area.bottom - footer,
        );
        pages.addAll(grid.paginate(numbered));
      }
    }
    return RecapLayout._(
      format,
      heading,
      brand,
      metrics,
      top,
      List.unmodifiable(pages),
    );
  }
}

class _Grid {
  _Grid(this.format, this.games);
  final RecapFormat format;
  final List<RecapGame> games;
  static const gap = 18.0;
  static const rowGap = 26.0;
  static const captionGap = 10.0;
  double get minimum => format == RecapFormat.story ? 200 : 180;

  // Prefer balanced counts if redistributing the last short page costs
  // no extra page. Long titles can make an equal split impossible.
  List<RecapPage> paginate(Rect area) {
    final pages = <RecapPage>[];
    for (var first = 0; first < games.length;) {
      final page = fit(first, area);
      pages.add(page);
      first += page.length;
    }
    if (pages.length < 2 || pages.last.length >= pages.first.length - 1) {
      return pages;
    }
    final balanced = <RecapPage>[];
    var start = 0;
    for (var left = pages.length; left > 0; left--) {
      final count = ((games.length - start) / left).ceil();
      final page = fit(start, area, count);
      if (page.length != count) return pages;
      balanced.add(page);
      start += count;
    }
    return balanced;
  }

  // Search from larger covers down. Once even a single line per row
  // cannot beat the current prefix, no title measurements are needed.
  RecapPage fit(int first, Rect area, [int? count]) {
    var best = <RecapTile>[];
    var bestWidth = 0.0;
    final remaining = count ?? games.length - first;
    final maxColumns = math.min(
      remaining,
      ((area.width + gap) / (minimum + gap)).floor(),
    );
    for (var columns = maxColumns; columns >= 1; columns--) {
      final cell = ((area.width + gap) / columns - gap).floorToDouble();
      final ceiling = math.min(cell, (area.height - 40) / 1.5).floorToDouble();
      for (var w = ceiling; w >= minimum; w = math.max(minimum, w - 12)) {
        final font = (w * 0.133).clamp(
          format == RecapFormat.horizontal ? 27.0 : 30.0,
          40.0,
        );
        final rows =
            ((area.height + rowGap) / (1.5 * w + captionGap + font + rowGap))
                .floor();
        final limit = math.min(remaining, rows * columns);
        if (limit > best.length || limit == best.length && w > bestWidth) {
          final candidate = _arrange(first, area, columns, w, font, limit);
          if (candidate.length > best.length ||
              candidate.length == best.length && w > bestWidth) {
            best = candidate;
            bestWidth = w;
          }
        }
        if (w == minimum || best.length == remaining && bestWidth >= w) break;
      }
    }
    if (best.isEmpty) throw const RecapDoesNotFit();
    return List.unmodifiable(best);
  }

  RecapPage _arrange(
    int first,
    Rect area,
    int columns,
    double width,
    double font,
    int limit,
  ) {
    final frames = <RecapTile>[];
    final cell = ((area.width + gap) / columns - gap).floorToDouble();
    final captionWidth = columns == 1 ? area.width : math.min(cell, width + 48);
    final stride = captionWidth + gap;
    final style = TextStyle(
      fontSize: font,
      height: 1.18,
      fontWeight: FontWeight.w500,
      color: BvColors.textPrimaryDark,
    );
    var y = area.top;
    var bottom = y;
    for (var i = 0; i < limit; i++) {
      if (i > 0 && i % columns == 0) y = bottom + rowGap;
      final game = games[first + i];
      final text = PosterText(
        TextSpan(text: game.title, style: style),
        captionWidth,
        align: TextAlign.center,
      );
      final height = text.measure();
      final frame = Rect.fromLTWH(0, y, width, width * 1.5);
      final caption = Rect.fromLTWH(
        (width - captionWidth) / 2,
        frame.bottom + captionGap,
        captionWidth,
        height,
      );
      if (caption.bottom > area.bottom) break;
      frames.add((game: game, frame: frame, caption: caption, text: text));
      bottom = math.max(bottom, caption.bottom);
    }
    for (var i = 0; i < frames.length; i++) {
      final rowStart = (i ~/ columns) * columns;
      final rowCount = math.min(columns, frames.length - rowStart);
      final left = area.center.dx - ((rowCount - 1) * stride + width) / 2;
      final delta = Offset(
        left + i % columns * stride,
        (area.bottom - bottom) / 2,
      );
      final tile = frames[i];
      frames[i] = (
        game: tile.game,
        frame: tile.frame.shift(delta),
        caption: tile.caption.shift(delta),
        text: tile.text,
      );
    }
    return frames;
  }
}
