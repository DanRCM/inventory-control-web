import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../blocs/blocs.dart';
import '../widgets/catalog_search_header.dart';
import '../widgets/product_table.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CatalogBloc, CatalogState>(
      builder: (context, state) {
        return SingleChildScrollView(
          padding: const .all(24.0),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              const CatalogHeader(),
              const SizedBox(height: 32),
              CatalogSearchHeader(
                selectedCategory: state.selectedCategory,
                selectedStatus: state.selectedStockStatus,
                categories: state.categories,
                onCategoryChanged: (val) =>
                    context.read<CatalogBloc>().add(FilterByCategory(val)),
                onStatusChanged: (val) =>
                    context.read<CatalogBloc>().add(FilterByStockStatus(val)),
                onSearchChanged: (val) =>
                    context.read<CatalogBloc>().add(SearchProducts(val)),
              ),
              const SizedBox(height: 24),
              ProductTable(products: state.filteredProducts),
              const SizedBox(height: 24),
              Text(
                'Total: ${state.filteredProducts.length} registro(s)',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        );
      },
    );
  }
}

class CatalogHeader extends StatelessWidget {
  const CatalogHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: .infinity,
      child: Wrap(
        alignment: .spaceBetween,
        runAlignment: .spaceBetween,
        crossAxisAlignment: .center,
        spacing: 16,
        runSpacing: 16,
        children: [
          Column(
            crossAxisAlignment: .start,
            spacing: 4.0,
            children: [
              Text(
                'Catálogo de Productos',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              Text(
                'Administra y gestiona tu ecosistema de inventario',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () => context.go('/catalog/new'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Theme.of(context).colorScheme.onPrimary,
              padding: const .symmetric(horizontal: 20, vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: .circular(4)),
            ),
            child: const Text('AÑADIR PRODUCTO'),
          ),
        ],
      ),
    );
  }
}
