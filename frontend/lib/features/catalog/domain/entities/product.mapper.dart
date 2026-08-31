// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'product.dart';

class ProductMapper extends ClassMapperBase<Product> {
  ProductMapper._();

  static ProductMapper? _instance;
  static ProductMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ProductMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'Product';

  static int _$id(Product v) => v.id;
  static const Field<Product, int> _f$id = Field('id', _$id);
  static String _$code(Product v) => v.code;
  static const Field<Product, String> _f$code = Field('code', _$code);
  static String _$name(Product v) => v.name;
  static const Field<Product, String> _f$name = Field('name', _$name);
  static String _$category(Product v) => v.category;
  static const Field<Product, String> _f$category = Field(
    'category',
    _$category,
  );
  static int _$quantity(Product v) => v.quantity;
  static const Field<Product, int> _f$quantity = Field('quantity', _$quantity);
  static double _$price(Product v) => v.price;
  static const Field<Product, double> _f$price = Field('price', _$price);
  static String _$location(Product v) => v.location;
  static const Field<Product, String> _f$location = Field(
    'location',
    _$location,
  );

  @override
  final MappableFields<Product> fields = const {
    #id: _f$id,
    #code: _f$code,
    #name: _f$name,
    #category: _f$category,
    #quantity: _f$quantity,
    #price: _f$price,
    #location: _f$location,
  };

  static Product _instantiate(DecodingData data) {
    return Product(
      id: data.dec(_f$id),
      code: data.dec(_f$code),
      name: data.dec(_f$name),
      category: data.dec(_f$category),
      quantity: data.dec(_f$quantity),
      price: data.dec(_f$price),
      location: data.dec(_f$location),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static Product fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<Product>(map);
  }

  static Product fromJson(String json) {
    return ensureInitialized().decodeJson<Product>(json);
  }
}

mixin ProductMappable {
  String toJson() {
    return ProductMapper.ensureInitialized().encodeJson<Product>(
      this as Product,
    );
  }

  Map<String, dynamic> toMap() {
    return ProductMapper.ensureInitialized().encodeMap<Product>(
      this as Product,
    );
  }

  ProductCopyWith<Product, Product, Product> get copyWith =>
      _ProductCopyWithImpl<Product, Product>(
        this as Product,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return ProductMapper.ensureInitialized().stringifyValue(this as Product);
  }

  @override
  bool operator ==(Object other) {
    return ProductMapper.ensureInitialized().equalsValue(
      this as Product,
      other,
    );
  }

  @override
  int get hashCode {
    return ProductMapper.ensureInitialized().hashValue(this as Product);
  }
}

extension ProductValueCopy<$R, $Out> on ObjectCopyWith<$R, Product, $Out> {
  ProductCopyWith<$R, Product, $Out> get $asProduct =>
      $base.as((v, t, t2) => _ProductCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class ProductCopyWith<$R, $In extends Product, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    int? id,
    String? code,
    String? name,
    String? category,
    int? quantity,
    double? price,
    String? location,
  });
  ProductCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _ProductCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, Product, $Out>
    implements ProductCopyWith<$R, Product, $Out> {
  _ProductCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<Product> $mapper =
      ProductMapper.ensureInitialized();
  @override
  $R call({
    int? id,
    String? code,
    String? name,
    String? category,
    int? quantity,
    double? price,
    String? location,
  }) => $apply(
    FieldCopyWithData({
      if (id != null) #id: id,
      if (code != null) #code: code,
      if (name != null) #name: name,
      if (category != null) #category: category,
      if (quantity != null) #quantity: quantity,
      if (price != null) #price: price,
      if (location != null) #location: location,
    }),
  );
  @override
  Product $make(CopyWithData data) => Product(
    id: data.get(#id, or: $value.id),
    code: data.get(#code, or: $value.code),
    name: data.get(#name, or: $value.name),
    category: data.get(#category, or: $value.category),
    quantity: data.get(#quantity, or: $value.quantity),
    price: data.get(#price, or: $value.price),
    location: data.get(#location, or: $value.location),
  );

  @override
  ProductCopyWith<$R2, Product, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _ProductCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

