import 'package:flutter/material.dart';
import 'package:inventory_pro/core/themes/kinetic_ledger_theme.dart';
import 'package:inventory_pro/features/catalog/presentation/widgets/product_table.dart'
    show TableHeaderText;
import 'package:inventory_pro/features/kardex/domain/entities/kardex_entry.dart';
import 'package:inventory_pro/features/transactions/domain/entities/transaction.dart';

class KardexTable extends StatelessWidget {
  final List<KardexEntry> entries;

  const KardexTable({super.key, required this.entries});

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      child: Column(
        children: [
          const KardexTableHeader(),
          const Divider(height: 1),
          if (entries.isEmpty)
            const Padding(
              padding: EdgeInsets.all(32.0),
              child: Text('No hay registros para mostrar'),
            )
          else
            ...entries.expand(
              (entry) => [
                KardexTableRow(
                  dateTime:
                      '${entry.dateTime.year}-${entry.dateTime.month.toString().padLeft(2, '0')}-${entry.dateTime.day.toString().padLeft(2, '0')} ${entry.dateTime.hour}:${entry.dateTime.minute.toString().padLeft(2, '0')}',
                  type: entry.type == TransactionType.income
                      ? 'ENTRADA'
                      : (entry.type == TransactionType.out
                            ? 'SALIDA'
                            : 'AJUSTE'),
                  user: entry.user,
                  qty: entry.quantity,
                ),
                const Divider(height: 1),
              ],
            ),
        ],
      ),
    );
  }
}

class KardexTableHeader extends StatelessWidget {
  const KardexTableHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(
        context,
      ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: const Row(
        children: [
          Expanded(flex: 3, child: TableHeaderText('FECHA Y HORA')),
          Expanded(flex: 2, child: TableHeaderText('TIPO')),
          Expanded(flex: 2, child: TableHeaderText('USUARIO')),
          Expanded(
            flex: 2,
            child: TableHeaderText('CANT.', textAlign: TextAlign.right),
          ),
        ],
      ),
    );
  }
}

class KardexTableRow extends StatelessWidget {
  final String dateTime;
  final String type;
  final String user;
  final int qty;

  const KardexTableRow({
    super.key,
    required this.dateTime,
    required this.type,
    required this.user,
    required this.qty,
  });

  @override
  Widget build(BuildContext context) {
    final typeColor = type == 'ENTRADA'
        ? const Color(0xFF10B981)
        : (type == 'SALIDA'
              ? const Color(0xFFF43F5E)
              : const Color(0xFFF59E0B));

    final isNegative = type == 'SALIDA';
    final displayQty = isNegative ? -qty : qty;
    final sign = displayQty > 0 ? '+' : '';

    return Padding(
      padding: const .symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              dateTime,
              style: KineticLedgerTheme.dataStyle(fontSize: 12),
            ),
          ),
          Expanded(
            flex: 2,
            child: Align(
              alignment: .centerLeft,
              child: Container(
                padding: const .symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: typeColor.withValues(alpha: 0.1),
                  borderRadius: .circular(999),
                ),
                child: Text(
                  type,
                  style: KineticLedgerTheme.dataStyle(
                    fontSize: 9,
                    color: typeColor,
                    fontWeight: .bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(user, style: Theme.of(context).textTheme.bodySmall),
          ),
          Expanded(
            flex: 2,
            child: Text(
              '$sign$displayQty',
              textAlign: .right,
              style: KineticLedgerTheme.dataStyle(
                color: displayQty > 0
                    ? const Color(0xFF10B981)
                    : (displayQty < 0 ? const Color(0xFFF43F5E) : Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
