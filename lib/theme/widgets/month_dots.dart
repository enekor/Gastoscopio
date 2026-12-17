import 'package:flutter/material.dart';
import 'package:cashly/theme/app_glass.dart';

/// Month progress: one dot per day, past days lit, today highlighted with a
/// soft glow, the rest dimmed.
class MonthDots extends StatelessWidget {
  final int day;
  final int daysInMonth;
  const MonthDots({super.key, required this.day, required this.daysInMonth});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final glass = Theme.of(context).extension<AppGlass>()!;
    final percent = (day / daysInMonth * 100).round();
    final caption = glass.capsLabel(fontSize: 10);
    // Glyph highlights today in its signal red; the other themes use their
    // primary colour, since their red/pink means "expense".
    final today = glass.frosted ? glass.expenseColor : scheme.primary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('$day / $daysInMonth', style: caption),
            Text('$percent%', style: caption),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var i = 1; i <= daysInMonth; i++)
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i == day
                      ? today
                      : i < day
                          ? scheme.onSurface
                          : scheme.onSurface.withValues(alpha: 0.16),
                  boxShadow: i == day
                      ? [BoxShadow(color: today, blurRadius: 8)]
                      : null,
                ),
              ),
          ],
        ),
      ],
    );
  }
}
