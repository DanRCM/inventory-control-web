import 'package:flutter/material.dart';

class CatalogSearchHeader extends StatelessWidget {
  final String? selectedCategory;
  final String? selectedStatus;
  final List<String> categories;
  final ValueChanged<String?> onCategoryChanged;
  final ValueChanged<String?> onStatusChanged;
  final ValueChanged<String> onSearchChanged;

  const CatalogSearchHeader({
    super.key,
    this.selectedCategory,
    this.selectedStatus,
    required this.categories,
    required this.onCategoryChanged,
    required this.onStatusChanged,
    required this.onSearchChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16.0,
      children: [
        TextField(
          onChanged: onSearchChanged,
          decoration: const InputDecoration(
            hintText: 'Buscar por nombre o código...',
            prefixIcon: Icon(Icons.search, size: 20),
            border: OutlineInputBorder(),
            contentPadding: .symmetric(horizontal: 16, vertical: 12),
          ),
        ),
        Row(
          spacing: 16.0,
          children: [
            Expanded(
              child: DropdownMenu<String?>(
                expandedInsets: .zero,
                initialSelection: selectedCategory,
                onSelected: onCategoryChanged,
                dropdownMenuEntries: [
                  const DropdownMenuEntry<String?>(
                    value: null,
                    label: 'Todas las categorías',
                  ),
                  ...categories.map(
                    (c) => DropdownMenuEntry<String?>(value: c, label: c),
                  ),
                ],
                label: const Text('Categoría'),
              ),
            ),
            Expanded(
              child: DropdownMenu<String?>(
                expandedInsets: .zero,
                initialSelection: selectedStatus,
                onSelected: onStatusChanged,
                dropdownMenuEntries: const [
                  DropdownMenuEntry<String?>(
                    value: null,
                    label: 'Todos los estados',
                  ),
                  DropdownMenuEntry<String?>(
                    value: 'ok',
                    label: 'En Stock (>= 20)',
                  ),
                  DropdownMenuEntry<String?>(
                    value: 'low',
                    label: 'Stock Bajo (< 20)',
                  ),
                  DropdownMenuEntry<String?>(
                    value: 'out',
                    label: 'Sin Stock (0)',
                  ),
                ],
                label: const Text('Estado de Stock'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
