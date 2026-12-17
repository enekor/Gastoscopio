import 'package:flutter/material.dart';
import 'package:cashly/common/money_format.dart';
import 'package:cashly/theme/app_glass.dart';
import 'package:cashly/theme/widgets/glass_card.dart';

/// Small income/expense summary card.
class StatTile extends StatelessWidget {
  final String label;
  final double amount;
  final String currency;
  final IconData icon;
  final bool isIncome;
  final VoidCallback? onTap;
  const StatTile({
    super.key,
    required this.label,
    required this.amount,
    required this.currency,
    required this.icon,
    this.isIncome = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final glass = Theme.of(context).extension<AppGlass>()!;
    final accent = isIncome ? glass.incomeColor : glass.expenseColor;
    return GlassCard(
      padding: const EdgeInsets.all(16),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: accent),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  glass.monoFontFamily != null ? label.toUpperCase() : label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: glass.monoFontFamily != null
                      ? glass.capsLabel(fontSize: 10)
                      : TextStyle(color: glass.mutedText, fontSize: 13),
                ),
              ),
              if (onTap != null)
                Icon(Icons.chevron_right, size: 16, color: glass.mutedText),
            ],
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              formatMoney(context, amount, currency),
              style: TextStyle(
                fontFamily: glass.monoFontFamily,
                color: scheme.onSurface,
                fontSize: glass.monoFontFamily != null ? 19 : 20,
                fontWeight: FontWeight.w700,
                letterSpacing: glass.monoFontFamily != null ? -0.5 : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
