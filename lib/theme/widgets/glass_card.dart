import 'package:flutter/material.dart';
import 'package:cashly/theme/app_glass.dart';

/// Card surface for the design system.
///
/// Note: we intentionally avoid a real [BackdropFilter] blur here. Stacking many
/// backdrop-blurred cards is very expensive on mobile and caused noticeable lag
/// on the blur-based themes. Instead we composite the translucent [AppGlass.glassFill]
/// over the theme surface to get a visible "glass" panel at near-zero cost.
///
/// For frosted themes ([AppGlass.frosted], Nothing OS 5 style) the panel stays
/// translucent so the soft ambient glows of [AppBackground] show through
/// (already blurry, so they read as frost) and gets a lit gradient edge.
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final double? radius;
  final bool gradientBorder;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.radius,
    this.gradientBorder = true,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final glass = Theme.of(context).extension<AppGlass>()!;
    final r = radius ?? glass.cardRadius;
    final borderRadius = BorderRadius.circular(r);

    final Widget content;
    if (glass.frosted) {
      content = CustomPaint(
        foregroundPainter: gradientBorder
            ? FrostedEdgePainter(
                radius: r,
                highlight: glass.glassHighlight,
                base: glass.glassBorder,
              )
            : null,
        child: Container(
          padding: padding ?? const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            gradient: frostedFill(glass),
            border: gradientBorder
                ? null
                : Border.all(color: glass.glassBorder, width: 1),
          ),
          child: child,
        ),
      );
    } else {
      content = Container(
        padding: padding ?? const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Color.alphaBlend(glass.glassFill, scheme.surface),
          borderRadius: borderRadius,
          border: Border.all(color: glass.glassBorder, width: 1),
        ),
        child: child,
      );
    }

    if (onTap == null) return content;
    return Material(
      color: Colors.transparent,
      borderRadius: borderRadius,
      clipBehavior: glass.frosted ? Clip.antiAlias : Clip.none,
      child: InkWell(
        borderRadius: borderRadius,
        onTap: onTap,
        child: content,
      ),
    );
  }

  /// Diagonal translucent fill: brighter at the top-left like light catching
  /// frosted glass, fading towards the bottom-right.
  static Gradient frostedFill(AppGlass glass) {
    final a = glass.glassFill.a;
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        glass.glassFill.withValues(alpha: (a * 1.6).clamp(0.0, 1.0)),
        glass.glassFill.withValues(alpha: a * 0.55),
      ],
    );
  }
}

/// Hairline border whose top edge is lit (specular highlight) and fades to a
/// faint base colour towards the bottom — the Nothing OS 5 glass rim.
class FrostedEdgePainter extends CustomPainter {
  final double radius;
  final Color highlight;
  final Color base;
  const FrostedEdgePainter({
    required this.radius,
    required this.highlight,
    required this.base,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(
      rect.deflate(0.5),
      Radius.circular(radius),
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [highlight, base, base.withValues(alpha: base.a * 0.5)],
        stops: const [0.0, 0.35, 1.0],
      ).createShader(rect);
    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(FrostedEdgePainter old) =>
      old.radius != radius || old.highlight != highlight || old.base != base;
}
