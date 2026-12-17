import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cashly/theme/app_glass.dart';

/// Full-screen background: theme gradient + optional user image fading out.
///
/// When there is no background image we use a paint-only [DecoratedBox] so the
/// child inherits the parent's constraints unchanged. Wrapping a scrollable in a
/// Container+Stack (loose constraints) made pushed screens (e.g. the credit-card
/// screen) scroll infinitely; DecoratedBox avoids that.
class AppBackground extends StatelessWidget {
  final Widget child;
  final String? imagePath;
  const AppBackground({super.key, required this.child, this.imagePath});

  @override
  Widget build(BuildContext context) {
    final glass = Theme.of(context).extension<AppGlass>()!;
    final hasImage = imagePath != null && imagePath!.isNotEmpty;

    // Ambient glows (frosted themes) are layered as nested paint-only
    // DecoratedBoxes so constraints still pass through untouched.
    Widget withGlows(Widget c) {
      if (glass.dotGrid) {
        // Painted behind the child; CustomPaint passes constraints through.
        c = CustomPaint(painter: const _DotGridPainter(), child: c);
      }
      for (final g in glass.ambientGlows.reversed) {
        c = DecoratedBox(decoration: BoxDecoration(gradient: g), child: c);
      }
      return c;
    }

    if (!hasImage) {
      return DecoratedBox(
        decoration: BoxDecoration(gradient: glass.backgroundGradient),
        child: withGlows(child),
      );
    }

    return Container(
      decoration: BoxDecoration(gradient: glass.backgroundGradient),
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.42,
            child: ShaderMask(
              shaderCallback: (rect) => const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.white, Colors.transparent],
              ).createShader(rect),
              blendMode: BlendMode.dstIn,
              child: Image.file(File(imagePath!), fit: BoxFit.cover),
            ),
          ),
          Positioned.fill(child: withGlows(child)),
        ],
      ),
    );
  }
}

/// Faint Glyph dot grid. Static, so it only repaints on resize.
class _DotGridPainter extends CustomPainter {
  const _DotGridPainter();

  static const double _spacing = 14;
  static const double _radius = 0.8;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0x12FFFFFF);
    for (double y = _spacing / 2; y < size.height; y += _spacing) {
      for (double x = _spacing / 2; x < size.width; x += _spacing) {
        canvas.drawCircle(Offset(x, y), _radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DotGridPainter oldDelegate) => false;
}
