import 'package:flutter/material.dart';
import '../../../../core/themes/kinetic_ledger_theme.dart';

class TransactionsTrendChart extends StatelessWidget {
  final List<double> trends;

  const TransactionsTrendChart({super.key, required this.trends});

  @override
  Widget build(BuildContext context) {
    final days = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];
    
    return Card.outlined(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'TENDENCIAS DE TRANSACCIONES',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.05,
                  ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 200,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(trends.length, (index) {
                  return TrendBar(
                    day: days[index],
                    heightFactor: trends[index],
                    isHighlighted: index == 2, // Highlight Mié as in design
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TrendBar extends StatelessWidget {
  final String day;
  final double heightFactor;
  final bool isHighlighted;

  const TrendBar({
    super.key,
    required this.day,
    required this.heightFactor,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 40,
          height: 140 * heightFactor,
          decoration: BoxDecoration(
            color: isHighlighted
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          day,
          style: KineticLedgerTheme.dataStyle(
            fontSize: 11,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
