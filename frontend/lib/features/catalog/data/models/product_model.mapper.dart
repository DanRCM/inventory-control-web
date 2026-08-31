// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'product_model.dart';

class ProductModelMapper extends ClassMapperBase<ProductModel> {
  ProductModelMapper._();

  static ProductModelMapper? _instance;
  static ProductModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ProductModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'ProductModel';

  static int _$id(ProductModel v) => v.id;
  static const Field<ProductModel, int> _f$id = Field('id', _$id);
  static String _$code(ProductModel v) => v.code;
  static const Field<ProductModel, String> _f$code = Field(
    'code',
    _$code,
    key: r'codigo',
  );
  static String _$name(ProductModel v) => v.name;
  static const Field<ProductModel, String> _f$name = Field(
    'name',
    _$name,
    key: r'nombre',
  );
  static String _$category(ProductModel v) => v.category;
  static const Field<ProductModel, String> _f$category = Field(
    'category',
    _$category,
    key: r'categoria',
  );
  static int _$stock(ProductModel v) => v.stock;
  static const Field<ProductModel, int> _f$stock = Field(
    'stock',
    _$stock,
    key: r'stock_actual',
  );
  static double _$price(ProductModel v) => v.price;
  static const Field<ProductModel, double> _f$price = Field(
    'price',
    _$price,
    key: r'precio',
  );
  static String _$location(ProductModel v) => v.location;
  static const Field<ProductModel, String> _f$location = Field(
    'location',
    _$location,
    key: r'ubicacion',
  );

  @override
  final MappableFields<ProductModel> fields = const {
    #id: _f$id,
    #code: _f$code,
    #name: _f$name,
    #category: _f$category,
    #stock: _f$stock,
    #price: _f$price,
    #location: _f$location,
  };

  static ProductModel _instantiate(DecodingData data) {
    return ProductModel(
      id: data.dec(_f$id),
      code: data.dec(_f$code),
      name: data.dec(_f$name),
      category: data.dec(_f$category),
      stock: data.dec(_f$stock),
      price: data.dec(_f$price),
      location: data.dec(_f$location),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static ProductModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ProductModel>(map);
  }

  static ProductModel fromJson(String json) {
    return ensureInitialized().decodeJson<ProductModel>(json);
  }
}

mixin ProductModelMappable {
  String toJson() {
    return ProductModelMapper.ensureInitialized().encodeJson<ProductModel>(
      this as ProductModel,
    );
  }

  Map<String, dynamic> toMap() {
    return ProductModelMapper.ensureInitialized().encodeMap<ProductModel>(
      this as ProductModel,
    );
  }

  ProductModelCopyWith<ProductModel, ProductModel, ProductModel> get copyWith =>
      _ProductModelCopyWithImpl<ProductModel, ProductModel>(
        this as ProductModel,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return ProductModelMapper.ensureInitialized().stringifyValue(
      this as ProductModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return ProductModelMapper.ensureInitialized().equalsValue(
      this as ProductModel,
      other,
    );
  }

  @override
  int get hashCode {
    return ProductModelMapper.ensureInitialized().hashValue(
      this as ProductModel,
    );
  }
}

extension ProductModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ProductModel, $Out> {
  ProductModelCopyWith<$R, ProductModel, $Out> get $asProductModel =>
      $base.as((v, t, t2) => _ProductModelCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class ProductModelCopyWith<$R, $In extends ProductModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    int? id,
    String? code,
    String? name,
    String? category,
    int? stock,
    double? price,
    String? location,
  });
  ProductModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _ProductModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ProductModel, $Out>
    implements ProductModelCopyWith<$R, ProductModel, $Out> {
  _ProductModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ProductModel> $mapper =
      ProductModelMapper.ensureInitialized();
  @override
  $R call({
    int? id,
    String? code,
    String? name,
    String? category,
    int? stock,
    double? price,
    String? location,
  }) => $apply(
    FieldCopyWithData({
      if (id != null) #id: id,
      if (code != null) #code: code,
      if (name != null) #name: name,
      if (category != null) #category: category,
      if (stock != null) #stock: stock,
      if (price != null) #price: price,
      if (location != null) #location: location,
    }),
  );
  @override
  ProductModel $make(CopyWithData data) => ProductModel(
    id: data.get(#id, or: $value.id),
    code: data.get(#code, or: $value.code),
    name: data.get(#name, or: $value.name),
    category: data.get(#category, or: $value.category),
    stock: data.get(#stock, or: $value.stock),
    price: data.get(#price, or: $value.price),
    location: data.get(#location, or: $value.location),
  );

  @override
  ProductModelCopyWith<$R2, ProductModel, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _ProductModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

