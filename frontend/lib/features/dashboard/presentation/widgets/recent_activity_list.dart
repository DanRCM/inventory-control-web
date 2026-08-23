import 'package:flutter/material.dart';

import '../../../../core/themes/kinetic_ledger_theme.dart';
import '../../../transactions/domain/entities/transaction.dart';
import '../../domain/entities/recent_activity.dart';

class RecentActivityList extends StatelessWidget {
  final List<RecentActivity> activities;

  const RecentActivityList({super.key, required this.activities});

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Padding(
            padding: const .all(16.0),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  'Actividad Reciente',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const .symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Expanded(flex: 2, child: _Header('Tipo')),
                Expanded(flex: 4, child: _Header('Item')),
                Expanded(flex: 1, child: _Header('Cant.', textAlign: .right)),
                Expanded(flex: 2, child: _Header('Usuario', textAlign: .right)),
                Expanded(
                  flex: 2,
                  child: _Header('Fecha/Hora', textAlign: .right),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          if (activities.isEmpty)
            const Padding(
              padding: .all(32.0),
              child: Center(child: Text('No hay actividad reciente')),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: activities.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final activity = activities[index];
                final isIncome = activity.type == TransactionType.income;
                final color = isIncome
                    ? const Color(0xFF10B981)
                    : const Color(0xFFF43F5E);
                final icon = isIncome ? Icons.south_west : Icons.north_east;

                return Padding(
                  padding: const .symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: .centerLeft,
                          child: Container(
                            padding: const .symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.1),
                              borderRadius: .circular(4),
                            ),
                            child: Row(
                              mainAxisSize: .min,
                              children: [
                                Icon(icon, size: 10, color: color),
                                const SizedBox(width: 4),
                                Text(
                                  isIncome ? 'ENTRADA' : 'SALIDA',
                                  style: KineticLedgerTheme.dataStyle(
                                    fontSize: 9,
                                    color: color,
                                    fontWeight: .bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 4,
                        child: Text(
                          activity.productName,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: .w500,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          activity.quantity,
                          textAlign: .right,
                          style: KineticLedgerTheme.dataStyle(
                            fontSize: 13,
                            color: color,
                            fontWeight: .bold,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          activity.userName,
                          textAlign: .right,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          activity.timeAgo,
                          textAlign: .right,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;
  const _Header(this.text, {this.textAlign});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: const TextStyle(
        fontSize: 11,
        color: Colors.grey,
        fontWeight: .bold,
      ),
    );
  }
}
