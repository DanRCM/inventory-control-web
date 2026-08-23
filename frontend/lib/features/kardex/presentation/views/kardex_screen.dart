import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_pro/features/catalog/presentation/blocs/blocs.dart';

import '../blocs/blocs.dart';
import '../widgets/kardex_table.dart';

class KardexScreen extends StatelessWidget {
  const KardexScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<KardexBloc, KardexState>(
      builder: (context, state) {
        return SingleChildScrollView(
          padding: const .all(24.0),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              const KardexHeader(),
              const SizedBox(height: 32),
              const KardexFilters(),
              const SizedBox(height: 24),
              KardexTable(entries: state.filteredEntries),
            ],
          ),
        );
      },
    );
  }
}

class KardexHeader extends StatelessWidget {
  const KardexHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              'Registro Kardex',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Historial detallado de movimientos de productos específicos.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class KardexFilters extends StatelessWidget {
  const KardexFilters({super.key});

  @override
  Widget build(BuildContext context) {
    final catalogState = context.watch<CatalogBloc>().state;
    final kardexBloc = context.read<KardexBloc>();
    final kardexState = kardexBloc.state;

    return Container(
      padding: const .all(16),
      decoration: BoxDecoration(
        color: Theme.of(
          context,
        ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        border: .all(color: Theme.of(context).colorScheme.outline),
        borderRadius: .circular(8),
      ),
      child: Row(
        spacing: 16.0,
        children: [
          Expanded(
            child: DropdownMenu<int>(
              expandedInsets: .zero,
              initialSelection: kardexState.selectedProductId,
              onSelected: (value) => kardexBloc.add(FilterByProduct(value)),
              dropdownMenuEntries: catalogState.products.map((p) {
                return DropdownMenuEntry(
                  value: p.id,
                  label: '${p.code} - ${p.name}',
                );
              }).toList(),
              label: const Text('Producto'),
              hintText: 'Seleccionar producto',
            ),
          ),
          Expanded(
            child: DropdownMenu<String>(
              expandedInsets: .zero,
              initialSelection: kardexState.selectedType,
              onSelected: (value) => kardexBloc.add(FilterByType(value)),
              dropdownMenuEntries: const [
                DropdownMenuEntry(value: 'all', label: 'Todos los movimientos'),
                DropdownMenuEntry(value: 'in', label: 'Entradas (IN)'),
                DropdownMenuEntry(value: 'out', label: 'Salidas (OUT)'),
              ],
              label: const Text('Tipo de Movimiento'),
            ),
          ),
        ],
      ),
    );
  }
}
