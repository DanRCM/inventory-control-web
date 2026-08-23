import 'package:dart_mappable/dart_mappable.dart';

import '../../domain/entities/kardex_entry.dart';

part 'kardex_state.mapper.dart';

@MappableClass()
class KardexState with KardexStateMappable {
  const KardexState({
    this.isLoading = false,
    this.entries = const [],
    this.filteredEntries = const [],
    this.selectedProductId,
    this.selectedType = 'all',
  });

  final bool isLoading;
  final List<KardexEntry> entries;
  final List<KardexEntry> filteredEntries;
  final int? selectedProductId;
  final String selectedType;
}
