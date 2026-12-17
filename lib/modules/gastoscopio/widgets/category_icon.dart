import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:cashly/common/tag_list.dart';
import 'package:cashly/theme/app_glass.dart';

/// Round category icon used by movement rows.
///
/// Frosted (Glyph) themes draw it as a thin outlined ring over a faint fill;
/// the rest keep the solid tonal circle.
class CategoryIcon extends StatelessWidget {
  final String? category;
  final double size;
  const CategoryIcon({super.key, required this.category, this.size = 40});

  static String iconPath(String? category) {
    if (category == null || category.isEmpty) {
      return 'assets/icons/miscellaneous.svg';
    }
    try {
      return getIconPath(category);
    } catch (_) {
      return 'assets/icons/miscellaneous.svg';
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final glass = Theme.of(context).extension<AppGlass>()!;
    final outlined = glass.frosted;
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.26),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: outlined ? glass.glassFill : scheme.surfaceContainerHigh,
        border: outlined
            ? Border.all(color: glass.glassBorder.withValues(alpha: 0.16))
            : null,
      ),
      child: SvgPicture.asset(
        iconPath(category),
        colorFilter: ColorFilter.mode(
          outlined ? scheme.onSurface : scheme.onSurfaceVariant,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}
