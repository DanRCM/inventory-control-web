import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:inventory_pro/core/themes/kinetic_ledger_theme.dart';
import 'package:inventory_pro/features/catalog/presentation/blocs/blocs.dart';

import '../../data/dashboard_repository.dart';
import '../blocs/blocs.dart';
import '../widgets/metric_card.dart';
import '../widgets/recent_activity_list.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DashboardBloc(
        context.read<CatalogBloc>(),
        context.read<DashboardRepository>(),
      )..add(LoadDashboardData()),
      child: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const .all(24.0),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                const DashboardHeader(),
                const SizedBox(height: 32),
                Row(
                  spacing: 16.0,
                  children: [
                    Expanded(
                      child: MetricCard(
                        label: 'Valor Total del Stock',
                        value: '\$${state.totalValue.toStringAsFixed(2)}',
                        icon: Icons.account_balance_wallet_outlined,
                      ),
                    ),
                    Expanded(
                      child: MetricCard(
                        label: 'Stock Crítico',
                        value: state.lowStockAlerts.toString(),
                        icon: Icons.warning_amber_rounded,
                        iconColor: const Color(0xFFF43F5E),
                        valueColor: const Color(0xFFF43F5E),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth < 800) {
                      return Column(
                        crossAxisAlignment: .start,
                        spacing: 24.0,
                        children: [
                          const AttentionRequiredPanel(),
                          RecentActivityList(
                            activities: state.recentActivities,
                          ),
                        ],
                      );
                    }
                    return Row(
                      crossAxisAlignment: .start,
                      spacing: 24.0,
                      children: [
                        const Expanded(
                          flex: 1,
                          child: AttentionRequiredPanel(),
                        ),
                        Expanded(
                          flex: 2,
                          child: RecentActivityList(
                            activities: state.recentActivities,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class AttentionRequiredPanel extends StatelessWidget {
  const AttentionRequiredPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final products = context.watch<CatalogBloc>().state.products;
    final lowStockProducts = products.where((p) => p.quantity < 20).toList();

    return Column(
      crossAxisAlignment: .start,
      spacing: 16.0,
      children: [
        Row(
          spacing: 8.0,
          children: [
            const Icon(Icons.error_outline, color: Color(0xFFF43F5E), size: 20),
            Expanded(
              child: Text(
                'Atención Requerida',
                overflow: .ellipsis,
                maxLines: 1,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        Card.outlined(
          child: Padding(
            padding: const .all(16.0),
            child: Column(
              spacing: 12.0,
              children: [
                if (lowStockProducts.isEmpty)
                  const Padding(
                    padding: .all(32.0),
                    child: Center(child: Text('No hay alertas pendientes')),
                  )
                else
                  ...lowStockProducts.take(3).map((p) => _LowStockItem(p)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _LowStockItem extends StatelessWidget {
  final dynamic p;
  const _LowStockItem(this.p);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .all(12),
      decoration: BoxDecoration(
        color: Theme.of(
          context,
        ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: .circular(4),
        border: .all(
          color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                p.name,
                style: const TextStyle(fontSize: 13, fontWeight: .bold),
              ),
              Container(
                padding: const .symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFF43F5E).withValues(alpha: 0.1),
                  borderRadius: .circular(4),
                ),
                child: Text(
                  '${p.quantity}',
                  style: KineticLedgerTheme.dataStyle(
                    fontSize: 10,
                    color: const Color(0xFFF43F5E),
                    fontWeight: .bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                'SKU: PRD-${p.id}',
                style: const TextStyle(fontSize: 11, color: Colors.grey),
              ),
              const Text(
                'RESTOCK',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: .bold,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                'Dashboard de Operaciones',
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 4),
              Text(
                'Resumen del estado del inventario y actividades recientes',
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        ElevatedButton(
          onPressed: () => context.go('/transactions'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: Theme.of(context).colorScheme.onPrimary,
            padding: const .symmetric(horizontal: 20, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: .circular(4)),
          ),
          child: const Text('NUEVA TRANSACCIÓN'),
        ),
      ],
    );
  }
}
