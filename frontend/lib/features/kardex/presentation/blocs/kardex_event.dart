abstract class KardexEvent {
  const KardexEvent();
}

class LoadKardexEntries extends KardexEvent {}

class FilterByProduct extends KardexEvent {
  final int? productId;
  const FilterByProduct(this.productId);
}

class FilterByType extends KardexEvent {
  final String? type;
  const FilterByType(this.type);
}
