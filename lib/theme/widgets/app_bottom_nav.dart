import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:cashly/theme/app_glass.dart';
import 'package:cashly/theme/widgets/glass_card.dart';

typedef NavItem = ({IconData icon, IconData selectedIcon, String label});

/// 5-slot bottom navigation: 4 tabs (2 + gap + 2) leaving a centered gap for
/// the docked FAB.
///
/// On frosted themes ([AppGlass.frosted]) it becomes a floating pill with a
/// real backdrop blur (Nothing OS 5 style). It is a single BackdropFilter, so
/// the cost stays low; the scaffold uses `extendBody` so content scrolls
/// behind it and gets frosted.
class AppBottomNav extends StatelessWidget {
  final List<NavItem> items; // expect length 4
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  const AppBottomNav({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final glass = Theme.of(context).extension<AppGlass>()!;
    final left = items.take(2).toList();
    final right = items.skip(2).toList();

    Widget tab(NavItem item, int index) {
      final sel = index == selectedIndex;
      final color = sel ? scheme.primary : glass.mutedText;
      return Expanded(
        child: InkWell(
          onTap: () => onSelected(index),
          borderRadius: BorderRadius.circular(glass.pillRadius),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(sel ? item.selectedIcon : item.icon, color: color, size: 24),
              const SizedBox(height: 2),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  color: color,
                  fontWeight: sel ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
              if (glass.frosted) ...[
                const SizedBox(height: 3),
                // Nothing-style red indicator dot under the active tab.
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: sel ? 1 : 0,
                  child: Container(
                    width: 4,
                    height: 4,
                    decoration: BoxDecoration(
                      color: glass.expenseColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    }

    final row = Row(
      children: [
        tab(left[0], 0),
        tab(left[1], 1),
        const SizedBox(width: 72), // gap for the FAB
        tab(right[0], 2),
        tab(right[1], 3),
      ],
    );

    if (glass.frosted) return _frosted(context, glass, row);

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      child: Container(
        height: 72,
        decoration: BoxDecoration(
          color: Color.alphaBlend(
            scheme.surfaceContainer.withValues(alpha: 0.98),
            scheme.surface,
          ),
          border: Border(top: BorderSide(color: glass.glassBorder)),
        ),
        child: SafeArea(top: false, child: row),
      ),
    );
  }

  Widget _frosted(BuildContext context, AppGlass glass, Widget row) {
    final radius = BorderRadius.circular(glass.pillRadius);
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 12 + bottomInset),
      child: CustomPaint(
        foregroundPainter: FrostedEdgePainter(
          radius: 36,
          highlight: glass.glassHighlight,
          base: glass.glassBorder,
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: glass.blurSigma,
              sigmaY: glass.blurSigma,
            ),
            child: Container(
              height: 72,
              // Smoked tint keeps labels legible over busy content.
              color: const Color(0x8C0E0E10),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: GlassCard.frostedFill(glass),
                ),
                child: Material(type: MaterialType.transparency, child: row),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
