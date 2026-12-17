import 'package:flutter/material.dart';
import 'package:cashly/data/models/movement_value.dart';
import 'package:cashly/modules/gastoscopio/widgets/category_icon.dart';
import 'package:cashly/theme/app_glass.dart';
import 'package:cashly/theme/widgets/amount_text.dart';

/// One movement as a row of a [GroupedGlassList]: category icon, description,
/// subtitle and signed amount. It has no card of its own; the group draws the
/// panel and the hairlines between rows.
class MovementRow extends StatelessWidget {
  final MovementValue movement;
  final String currency;

  /// Second line. Defaults to the category.
  final String? subtitle;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const MovementRow({
    super.key,
    required this.movement,
    required this.currency,
    this.subtitle,
    this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final glass = Theme.of(context).extension<AppGlass>()!;
    final category = movement.category;
    final secondLine =
        subtitle ?? ((category != null && category.isNotEmpty) ? category : null);

    return InkWell(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            CategoryIcon(category: category),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movement.description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: scheme.onSurface,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (secondLine != null) ...[
                    const SizedBox(height: 3),
                    Text(
                      secondLine,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: glass.mutedText, fontSize: 12),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            AmountText(
              amount: movement.amount,
              currency: currency,
              isExpense: movement.isExpense,
              signed: true,
              fontSize: 15,
            ),
          ],
        ),
      ),
    );
  }
}

/// [MovementRow] that expands in place to show [expandedContent].
class MovementTile extends StatelessWidget {
  final MovementValue movement;
  final bool isExpanded;
  final VoidCallback onTap;
  final Widget expandedContent;
  final String currency;
  final VoidCallback? onLongPress;
  final String? subtitle;

  const MovementTile({
    required this.movement,
    required this.isExpanded,
    required this.onTap,
    required this.expandedContent,
    required this.currency,
    this.onLongPress,
    this.subtitle,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        MovementRow(
          movement: movement,
          currency: currency,
          subtitle: subtitle,
          onTap: onTap,
          onLongPress: onLongPress,
        ),
        AnimatedCrossFade(
          firstChild: const SizedBox(width: double.infinity, height: 0),
          secondChild: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            child: expandedContent,
          ),
          crossFadeState:
              isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 300),
          sizeCurve: Curves.easeInOutCubic,
        ),
      ],
    );
  }
}
