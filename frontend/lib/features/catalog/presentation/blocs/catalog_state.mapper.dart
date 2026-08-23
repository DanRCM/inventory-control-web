// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'catalog_state.dart';

class CatalogStateMapper extends ClassMapperBase<CatalogState> {
  CatalogStateMapper._();

  static CatalogStateMapper? _instance;
  static CatalogStateMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = CatalogStateMapper._());
      ProductMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'CatalogState';

  static bool _$isLoading(CatalogState v) => v.isLoading;
  static const Field<CatalogState, bool> _f$isLoading = Field(
    'isLoading',
    _$isLoading,
    opt: true,
    def: false,
  );
  static List<Product> _$products(CatalogState v) => v.products;
  static const Field<CatalogState, List<Product>> _f$products = Field(
    'products',
    _$products,
    opt: true,
    def: const [],
  );
  static List<Product> _$filteredProducts(CatalogState v) => v.filteredProducts;
  static const Field<CatalogState, List<Product>> _f$filteredProducts = Field(
    'filteredProducts',
    _$filteredProducts,
    opt: true,
    def: const [],
  );
  static String? _$selectedCategory(CatalogState v) => v.selectedCategory;
  static const Field<CatalogState, String> _f$selectedCategory = Field(
    'selectedCategory',
    _$selectedCategory,
    opt: true,
  );
  static String? _$selectedStockStatus(CatalogState v) => v.selectedStockStatus;
  static const Field<CatalogState, String> _f$selectedStockStatus = Field(
    'selectedStockStatus',
    _$selectedStockStatus,
    opt: true,
  );
  static String _$searchQuery(CatalogState v) => v.searchQuery;
  static const Field<CatalogState, String> _f$searchQuery = Field(
    'searchQuery',
    _$searchQuery,
    opt: true,
    def: '',
  );

  @override
  final MappableFields<CatalogState> fields = const {
    #isLoading: _f$isLoading,
    #products: _f$products,
    #filteredProducts: _f$filteredProducts,
    #selectedCategory: _f$selectedCategory,
    #selectedStockStatus: _f$selectedStockStatus,
    #searchQuery: _f$searchQuery,
  };

  static CatalogState _instantiate(DecodingData data) {
    return CatalogState(
      isLoading: data.dec(_f$isLoading),
      products: data.dec(_f$products),
      filteredProducts: data.dec(_f$filteredProducts),
      selectedCategory: data.dec(_f$selectedCategory),
      selectedStockStatus: data.dec(_f$selectedStockStatus),
      searchQuery: data.dec(_f$searchQuery),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static CatalogState fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<CatalogState>(map);
  }

  static CatalogState fromJson(String json) {
    return ensureInitialized().decodeJson<CatalogState>(json);
  }
}

mixin CatalogStateMappable {
  String toJson() {
    return CatalogStateMapper.ensureInitialized().encodeJson<CatalogState>(
      this as CatalogState,
    );
  }

  Map<String, dynamic> toMap() {
    return CatalogStateMapper.ensureInitialized().encodeMap<CatalogState>(
      this as CatalogState,
    );
  }

  CatalogStateCopyWith<CatalogState, CatalogState, CatalogState> get copyWith =>
      _CatalogStateCopyWithImpl<CatalogState, CatalogState>(
        this as CatalogState,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return CatalogStateMapper.ensureInitialized().stringifyValue(
      this as CatalogState,
    );
  }

  @override
  bool operator ==(Object other) {
    return CatalogStateMapper.ensureInitialized().equalsValue(
      this as CatalogState,
      other,
    );
  }

  @override
  int get hashCode {
    return CatalogStateMapper.ensureInitialized().hashValue(
      this as CatalogState,
    );
  }
}

extension CatalogStateValueCopy<$R, $Out>
    on ObjectCopyWith<$R, CatalogState, $Out> {
  CatalogStateCopyWith<$R, CatalogState, $Out> get $asCatalogState =>
      $base.as((v, t, t2) => _CatalogStateCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class CatalogStateCopyWith<$R, $In extends CatalogState, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<$R, Product, ProductCopyWith<$R, Product, Product>> get products;
  ListCopyWith<$R, Product, ProductCopyWith<$R, Product, Product>>
  get filteredProducts;
  $R call({
    bool? isLoading,
    List<Product>? products,
    List<Product>? filteredProducts,
    String? selectedCategory,
    String? selectedStockStatus,
    String? searchQuery,
  });
  CatalogStateCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _CatalogStateCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, CatalogState, $Out>
    implements CatalogStateCopyWith<$R, CatalogState, $Out> {
  _CatalogStateCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<CatalogState> $mapper =
      CatalogStateMapper.ensureInitialized();
  @override
  ListCopyWith<$R, Product, ProductCopyWith<$R, Product, Product>>
  get products => ListCopyWith(
    $value.products,
    (v, t) => v.copyWith.$chain(t),
    (v) => call(products: v),
  );
  @override
  ListCopyWith<$R, Product, ProductCopyWith<$R, Product, Product>>
  get filteredProducts => ListCopyWith(
    $value.filteredProducts,
    (v, t) => v.copyWith.$chain(t),
    (v) => call(filteredProducts: v),
  );
  @override
  $R call({
    bool? isLoading,
    List<Product>? products,
    List<Product>? filteredProducts,
    Object? selectedCategory = $none,
    Object? selectedStockStatus = $none,
    String? searchQuery,
  }) => $apply(
    FieldCopyWithData({
      if (isLoading != null) #isLoading: isLoading,
      if (products != null) #products: products,
      if (filteredProducts != null) #filteredProducts: filteredProducts,
      if (selectedCategory != $none) #selectedCategory: selectedCategory,
      if (selectedStockStatus != $none)
        #selectedStockStatus: selectedStockStatus,
      if (searchQuery != null) #searchQuery: searchQuery,
    }),
  );
  @override
  CatalogState $make(CopyWithData data) => CatalogState(
    isLoading: data.get(#isLoading, or: $value.isLoading),
    products: data.get(#products, or: $value.products),
    filteredProducts: data.get(#filteredProducts, or: $value.filteredProducts),
    selectedCategory: data.get(#selectedCategory, or: $value.selectedCategory),
    selectedStockStatus: data.get(
      #selectedStockStatus,
      or: $value.selectedStockStatus,
    ),
    searchQuery: data.get(#searchQuery, or: $value.searchQuery),
  );

  @override
  CatalogStateCopyWith<$R2, CatalogState, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _CatalogStateCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

