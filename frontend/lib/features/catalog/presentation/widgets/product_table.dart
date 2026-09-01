import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:inventory_pro/features/kardex/presentation/blocs/kardex_bloc.dart';
import 'package:inventory_pro/features/kardex/presentation/blocs/kardex_event.dart';
import 'package:provider/provider.dart';

import '../../../../core/themes/kinetic_ledger_theme.dart';
import '../../domain/entities/product.dart';
import '../blocs/catalog_bloc.dart';
import '../blocs/catalog_event.dart';

class ProductTable extends StatelessWidget {
  final List<Product> products;

  const ProductTable({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      child: Column(
        children: [
          const ProductTableHeader(),
          const Divider(height: 1),
          if (products.isEmpty)
            const Padding(
              padding: .all(32.0),
              child: Center(child: Text('No hay productos en el catálogo')),
            )
          else
            ...products.expand(
              (product) => [
                ProductTableRow(product: product, isLow: product.quantity < 20),
                const Divider(height: 1),
              ],
            ),
        ],
      ),
    );
  }
}

class ProductTableHeader extends StatelessWidget {
  const ProductTableHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(
        context,
      ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
      padding: const .symmetric(horizontal: 16, vertical: 12),
      child: const Row(
        children: [
          Expanded(flex: 2, child: TableHeaderText('ID PRODUCTO')),
          Expanded(flex: 4, child: TableHeaderText('NOMBRE DEL PRODUCTO')),
          Expanded(flex: 2, child: TableHeaderText('CATEGORÍA')),
          Expanded(flex: 2, child: TableHeaderText('UBICACIÓN')),
          Expanded(flex: 2, child: TableHeaderText('NIVEL STOCK')),
          Expanded(
            flex: 2,
            child: TableHeaderText('PRECIO UNIT.', textAlign: .right),
          ),
          SizedBox(width: 48),
        ],
      ),
    );
  }
}

class TableHeaderText extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;

  const TableHeaderText(this.text, {super.key, this.textAlign});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: .w700,
        color: const Color(0xFFC4C7C9),
        letterSpacing: 0.05,
      ),
    );
  }
}

class ProductTableRow extends StatelessWidget {
  final Product product;
  final bool isLow;

  const ProductTableRow({super.key, required this.product, this.isLow = false});

  @override
  Widget build(BuildContext context) {
    final statusColor = isLow
        ? const Color(0xFFF59E0B)
        : const Color(0xFF10B981);

    return Padding(
      padding: const .symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              'PRD-${product.id}',
              style: KineticLedgerTheme.dataStyle(),
            ),
          ),
          Expanded(
            flex: 4,
            child: Text(
              product.name,
              style: const TextStyle(fontWeight: .w500),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              product.category,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              product.location,
              style: KineticLedgerTheme.dataStyle(),
              overflow: .fade,
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(color: statusColor, shape: .circle),
                ),
                const SizedBox(width: 8),
                Text(
                  '${product.quantity}',
                  style: KineticLedgerTheme.dataStyle(),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              '\$${product.price.toStringAsFixed(2)}',
              textAlign: .right,
              style: KineticLedgerTheme.dataStyle(),
            ),
          ),
          SizedBox(
            width: 48,
            child: PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert, size: 20),
              onSelected: (value) {
                if (value == 'kardex') {
                  context.read<KardexBloc>().add(FilterByProduct(product.id));
                  context.go('/kardex');
                } else if (value == 'edit') {
                  context.go('/catalog/edit', extra: product);
                } else if (value == 'delete') {
                  _showDeleteConfirmation(context);
                }
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'kardex',
                  child: ListTile(
                    leading: Icon(Icons.history, size: 20),
                    title: Text('Ver Kardex', style: TextStyle(fontSize: 13)),
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                  ),
                ),
                const PopupMenuItem(
                  value: 'edit',
                  child: ListTile(
                    leading: Icon(Icons.edit_outlined, size: 20),
                    title: Text('Editar', style: TextStyle(fontSize: 13)),
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                  ),
                ),
                PopupMenuItem(
                  value: 'delete',
                  child: ListTile(
                    leading: Icon(
                      Icons.delete_outline,
                      size: 20,
                      color: Theme.of(context).colorScheme.error,
                    ),
                    title: Text(
                      'Eliminar',
                      style: TextStyle(
                        fontSize: 13,
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar Producto'),
        content: Text(
          '¿Estás seguro de que deseas eliminar "${product.name}"? '
          'Esta acción no se puede deshacer.',
        ),
        actions: [
          TextButton(onPressed: context.pop, child: const Text('Cancelar')),
          TextButton(
            onPressed: () {
              context.read<CatalogBloc>().add(DeleteProduct(product.id));
              context.pop();
            },
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}
