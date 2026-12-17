import 'package:flutter/material.dart';
import 'package:cashly/common/money_format.dart';
import 'package:cashly/theme/app_glass.dart';

class AmountText extends StatelessWidget {
  final double amount;
  final String currency;
  final bool? isExpense;
  final bool signed;
  final double fontSize;
  final Color? color;
  const AmountText({
    super.key,
    required this.amount,
    required this.currency,
    this.isExpense,
    this.signed = false,
    this.fontSize = 40,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final glass = Theme.of(context).extension<AppGlass>()!;
    String prefix = '';
    double value = amount;
    Color resolved = color ?? scheme.onSurface;
    if (signed && isExpense != null) {
      prefix = isExpense! ? '-' : '+';
      value = amount.abs();
      resolved = color ?? (isExpense! ? glass.expenseColor : glass.incomeColor);
    }
    final style = TextStyle(
      fontFamily: glass.monoFontFamily,
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.5,
      color: resolved,
    );
    final money = formatMoney(context, value, currency);

    // Glyph: only the sign carries the accent, the figure stays neutral.
    if (glass.tintSignOnly && prefix.isNotEmpty && color == null) {
      return Text.rich(
        TextSpan(
          style: style.copyWith(color: scheme.onSurface),
          children: [
            TextSpan(
              text: prefix,
              style: TextStyle(
                color: isExpense! ? glass.expenseColor : scheme.onSurface,
              ),
            ),
            TextSpan(text: money),
          ],
        ),
      );
    }
    return Text('$prefix$money', style: style);
  }
}
