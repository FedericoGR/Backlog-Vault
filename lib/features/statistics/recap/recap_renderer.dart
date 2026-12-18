import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../core/design_system/bv_tokens.dart';
import 'recap_layout.dart';

typedef ReadCover = Future<Uint8List?> Function(String path);

/// A page is the unit of decoding, display and export.
class RecapRenderer {
  const RecapRenderer(this.read);
  final ReadCover read;

  Future<Uint8List> render(RecapLayout layout, int index) async {
    final format = layout.format;
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    const margin = RecapLayout.margin;
    final right = format.width - margin;
    canvas.drawColor(BvColors.darkBackground, BlendMode.src);
    layout.heading.paint(canvas, const Offset(margin, margin));
    layout.brand.paint(canvas, Offset(right - 300, margin + 10));
    layout.metrics.paint(
      canvas,
      Offset(margin, layout.top - layout.metrics.measure() - 26),
    );
    try {
      for (final tile in layout.pages[index]) {
        await _cover(canvas, tile);
        tile.text.paint(canvas, tile.caption.topLeft);
      }
      if (layout.pages.length > 1) {
        String number(int n) => n.toString().padLeft(2, '0');
        final counter = PosterText(
          TextSpan(
            text: '${number(index + 1)} / ${number(layout.pages.length)}',
            style: const TextStyle(
              fontSize: 26,
              color: BvColors.textSecondaryDark,
            ),
          ),
          300,
          align: TextAlign.right,
        );
        counter.paint(
          canvas,
          Offset(right - 300, format.height - margin - counter.measure()),
        );
      }
      final picture = recorder.endRecording();
      try {
        final image = await picture.toImage(format.width, format.height);
        try {
          final data = await image.toByteData(format: ui.ImageByteFormat.png);
          if (data == null) throw Exception('PNG encoding failed');
          return Uint8List.sublistView(data);
        } finally {
          image.dispose();
        }
      } finally {
        picture.dispose();
      }
    } finally {
      if (recorder.isRecording) recorder.endRecording().dispose();
    }
  }

  Future<void> _cover(Canvas canvas, RecapTile tile) async {
    final frame = tile.frame;
    final bounds = RRect.fromRectAndRadius(
      frame,
      const Radius.circular(BvRadii.lg),
    );
    canvas.drawRRect(bounds, Paint()..color = BvColors.darkSurfaceRaised);
    final image = await _decode(tile.game.cover, frame.size);
    if (image == null) {
      const icon = Icons.image_outlined;
      final mark = PosterText(
        TextSpan(
          text: String.fromCharCode(icon.codePoint),
          style: TextStyle(
            fontFamily: icon.fontFamily,
            fontSize: frame.width * .24,
            color: BvColors.textMutedDark,
          ),
        ),
        frame.width,
        align: TextAlign.center,
      );
      mark.paint(
        canvas,
        Offset(frame.left, frame.center.dy - mark.measure() / 2),
      );
      return;
    }
    try {
      paintImage(
        canvas: canvas,
        rect: frame,
        image: image,
        fit: BoxFit.contain,
        filterQuality: FilterQuality.medium,
      );
    } finally {
      image.dispose();
    }
  }

  Future<ui.Image?> _decode(String? path, Size frame) async {
    if (path == null || path.trim().isEmpty) return null;
    try {
      final bytes = await read(path);
      if (bytes == null || bytes.isEmpty) return null;
      final buffer = await ui.ImmutableBuffer.fromUint8List(bytes);
      try {
        final descriptor = await ui.ImageDescriptor.encoded(buffer);
        try {
          final source = Size(
            descriptor.width.toDouble(),
            descriptor.height.toDouble(),
          );
          final size = applyBoxFit(BoxFit.scaleDown, source, frame).destination;
          final codec = await descriptor.instantiateCodec(
            targetWidth: size.width.ceil(),
            targetHeight: size.height.ceil(),
          );
          try {
            return (await codec.getNextFrame()).image;
          } finally {
            codec.dispose();
          }
        } finally {
          descriptor.dispose();
        }
      } finally {
        buffer.dispose();
      }
    } on Exception {
      // A missing or undecodable cover never invalidates its record.
      return null;
    }
  }
}
