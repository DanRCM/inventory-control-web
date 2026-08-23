import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:inventory_pro/features/catalog/domain/entities/product.dart';
import 'package:inventory_pro/features/catalog/presentation/blocs/blocs.dart';
import 'package:inventory_pro/features/kardex/presentation/blocs/blocs.dart';
import 'package:inventory_pro/features/shared/presentation/blocs/blocs.dart';

import '../../../../core/themes/kinetic_ledger_theme.dart';
import '../blocs/blocs.dart';

class TransactionForm extends StatelessWidget {
  const TransactionForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<TransactionsBloc, TransactionsState>(
      listenWhen: (previous, current) =>
          (previous.isLoading && !current.isLoading) ||
          (previous.errorMessage != current.errorMessage),
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage!),
              backgroundColor: const Color(0xFFF43F5E),
            ),
          );
        } else if (!state.isLoading && state.items.isEmpty) {
          // Refrescar el catálogo y el kardex para ver los nuevos datos
          context.read<CatalogBloc>().add(const LoadCatalog());
          context.read<KardexBloc>().add(LoadKardexEntries());

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Transacción procesada con éxito'),
              backgroundColor: Color(0xFF10B981),
            ),
          );
        }
      },
      child: BlocBuilder<TransactionsBloc, TransactionsState>(
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TransactionSectionHeader(title: 'DETALLES DEL MOVIMIENTO'),
              const SizedBox(height: 16),
              Card.outlined(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: DropdownMenu<String>(
                              width: double.infinity,
                              initialSelection: state.transactionType,
                              onSelected: (value) => context
                                  .read<TransactionsBloc>()
                                  .add(ChangeTransactionType(value!)),
                              dropdownMenuEntries: const [
                                DropdownMenuEntry(
                                  value: 'in',
                                  label: 'Entrada (Stock-In)',
                                ),
                                DropdownMenuEntry(
                                  value: 'out',
                                  label: 'Salida (Stock-Out)',
                                ),
                              ],
                              label: const Text('Tipo de Transacción'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      const TransactionItemsTable(),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              const TransactionFormActions(),
            ],
          );
        },
      ),
    );
  }
}

class TransactionSectionHeader extends StatelessWidget {
  final String title;

  const TransactionSectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
        fontWeight: FontWeight.bold,
        letterSpacing: 0.05,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class TransactionItemsTable extends StatelessWidget {
  const TransactionItemsTable({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<TransactionsBloc>().state;
    return Column(
      children: [
        Container(
          color: Theme.of(
            context,
          ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: const Row(
            children: [
              Expanded(
                flex: 4,
                child: TransactionTableHeaderText(text: 'PRODUCTO'),
              ),
              Expanded(
                flex: 2,
                child: TransactionTableHeaderText(text: 'STOCK ACTUAL'),
              ),
              Expanded(
                flex: 2,
                child: TransactionTableHeaderText(text: 'CANTIDAD'),
              ),
              Expanded(
                flex: 2,
                child: TransactionTableHeaderText(text: 'NUEVO SALDO'),
              ),
              SizedBox(width: 40),
            ],
          ),
        ),
        ...state.items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          return TransactionItemRow(
            index: index,
            product: item.productName,
            current: item.currentStock.toString(),
            qty: item.quantity.toString(),
            balance: item.newBalance.toString(),
          );
        }),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: () => context.read<TransactionsBloc>().add(AddItemRow()),
          icon: const Icon(Icons.add_circle_outline, size: 18),
          label: const Text('AÑADIR LÍNEA'),
        ),
      ],
    );
  }
}

class TransactionTableHeaderText extends StatelessWidget {
  final String text;

  const TransactionTableHeaderText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.inter(
        fontSize: 10,
        fontWeight: FontWeight.bold,
        color: const Color(0xFFC4C7C9),
      ),
    );
  }
}

class TransactionItemRow extends StatelessWidget {
  final int index;
  final String product;
  final String current;
  final String qty;
  final String balance;

  const TransactionItemRow({
    super.key,
    required this.index,
    required this.product,
    required this.current,
    required this.qty,
    required this.balance,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: BlocBuilder<CatalogBloc, CatalogState>(
              builder: (context, catalogState) {
                // Obtener IDs de productos ya seleccionados en OTRAS filas
                final selectedIds = context
                    .watch<TransactionsBloc>()
                    .state
                    .items
                    .asMap()
                    .entries
                    .where((e) => e.key != index)
                    .map((e) => e.value.productId)
                    .whereType<int>()
                    .toSet();

                // Filtrar la lista del catálogo
                final availableProducts = catalogState.products
                    .where((p) => !selectedIds.contains(p.id))
                    .toList();

                return DropdownMenu<Product>(
                  expandedInsets: .zero,
                  hintText: 'Seleccionar...',
                  inputDecorationTheme: const InputDecorationTheme(
                    border: .none,
                    contentPadding: .symmetric(horizontal: 8),
                  ),
                  textStyle: const TextStyle(fontSize: 13),
                  onSelected: (p) {
                    if (p != null) {
                      context.read<TransactionsBloc>().add(
                        SelectProduct(index, p),
                      );
                    }
                  },
                  dropdownMenuEntries: availableProducts.map((p) {
                    return DropdownMenuEntry(
                      value: p,
                      label: p.name,
                      style: MenuItemButton.styleFrom(
                        textStyle: const TextStyle(fontSize: 13),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(current, style: KineticLedgerTheme.dataStyle()),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const .symmetric(horizontal: 8.0),
              child: Row(
                spacing: 8.0,
                children: [
                  IconButton(
                    onPressed: () {
                      final currentQty = int.tryParse(qty) ?? 0;
                      if (currentQty > 0) {
                        context.read<TransactionsBloc>().add(
                          UpdateItemQuantity(index, currentQty - 1),
                        );
                      }
                    },
                    icon: const Icon(Icons.remove, size: 16),
                    padding: .zero,
                    constraints: const BoxConstraints(),
                  ),
                  Expanded(
                    child: SizedBox(
                      height: 32,
                      child: TextField(
                        textAlign: .center,
                        keyboardType: .number,
                        decoration: const InputDecoration(
                          contentPadding: .zero,
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (value) {
                          final q = int.tryParse(value) ?? 0;
                          context.read<TransactionsBloc>().add(
                            UpdateItemQuantity(index, q),
                          );
                        },
                        controller: TextEditingController(text: qty)
                          ..selection = TextSelection.fromPosition(
                            TextPosition(offset: qty.length),
                          ),
                        style: KineticLedgerTheme.dataStyle(),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      final currentQty = int.tryParse(qty) ?? 0;
                      context.read<TransactionsBloc>().add(
                        UpdateItemQuantity(index, currentQty + 1),
                      );
                    },
                    icon: const Icon(Icons.add, size: 16),
                    padding: .zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              balance,
              style: KineticLedgerTheme.dataStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            width: 40,
            child: IconButton(
              icon: const Icon(
                Icons.delete_outline,
                size: 18,
                color: Color(0xFFF43F5E),
              ),
              onPressed: () =>
                  context.read<TransactionsBloc>().add(RemoveItemRow(index)),
            ),
          ),
        ],
      ),
    );
  }
}

class TransactionFormActions extends StatelessWidget {
  const TransactionFormActions({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<TransactionsBloc>().state.isLoading;
    final responsible = context.watch<AuthBloc>().state.currentUser;

    return Row(
      mainAxisAlignment: .end,
      children: [
        ElevatedButton.icon(
          onPressed: isLoading
              ? null
              : () => context.read<TransactionsBloc>().add(
                  SubmitTransaction(responsible),
                ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: Theme.of(context).colorScheme.onPrimary,
            padding: const .symmetric(horizontal: 24, vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: .circular(4)),
          ),
          icon: isLoading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Icon(Icons.save_outlined),
          label: Text(isLoading ? 'PROCESANDO...' : 'PROCESAR TRANSACCIÓN'),
        ),
      ],
    );
  }
}
