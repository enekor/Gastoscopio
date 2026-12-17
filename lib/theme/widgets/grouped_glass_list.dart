import 'package:flutter/material.dart';
import 'package:cashly/theme/app_glass.dart';
import 'package:cashly/theme/widgets/glass_card.dart';

/// Inset-grouped list: several rows sharing ONE glass panel, separated by
/// hairlines instead of each row being its own floating card.
///
/// Rows should use horizontal padding 16 and a 40 px leading icon followed by
/// a 14 px gap, so the divider lines up with the text ([dividerIndent]).
class GroupedGlassList extends StatelessWidget {
  final List<Widget> children;
  final double dividerIndent;

  const GroupedGlassList({
    super.key,
    required this.children,
    this.dividerIndent = GroupDivider.defaultIndent,
  });

  @override
  Widget build(BuildContext context) {
    final glass = Theme.of(context).extension<AppGlass>()!;
    final radius = BorderRadius.circular(glass.cardRadius);
    return GlassCard(
      padding: EdgeInsets.zero,
      child: ClipRRect(
        // Clip ripples and swipe-to-dismiss backgrounds to the panel shape.
        borderRadius: radius,
        child: Material(
          type: MaterialType.transparency,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < children.length; i++) ...[
                if (i > 0) GroupDivider(indent: dividerIndent),
                children[i],
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Hairline separator between rows of a [GroupedGlassList].
class GroupDivider extends StatelessWidget {
  /// 16 row padding + 40 icon + 14 gap.
  static const double defaultIndent = 70;
  final double indent;
  const GroupDivider({super.key, this.indent = defaultIndent});

  @override
  Widget build(BuildContext context) {
    final glass = Theme.of(context).extension<AppGlass>()!;
    return Padding(
      padding: EdgeInsetsDirectional.only(start: indent),
      child: Container(
        height: 1,
        color: glass.glassBorder.withValues(alpha: glass.glassBorder.a * 0.7),
      ),
    );
  }
}
