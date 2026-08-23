// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'transaction_model.dart';

class TransactionTypeModelMapper extends EnumMapper<TransactionTypeModel> {
  TransactionTypeModelMapper._();

  static TransactionTypeModelMapper? _instance;
  static TransactionTypeModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = TransactionTypeModelMapper._());
    }
    return _instance!;
  }

  static TransactionTypeModel fromValue(dynamic value) {
    ensureInitialized();
    return MapperContainer.globals.fromValue(value);
  }

  @override
  TransactionTypeModel decode(dynamic value) {
    switch (value) {
      case 'INGRESO':
        return TransactionTypeModel.income;
      case 'SALIDA':
        return TransactionTypeModel.out;
      case 'AJUSTE':
        return TransactionTypeModel.adjust;
      default:
        throw MapperException.unknownEnumValue(value);
    }
  }

  @override
  dynamic encode(TransactionTypeModel self) {
    switch (self) {
      case TransactionTypeModel.income:
        return 'INGRESO';
      case TransactionTypeModel.out:
        return 'SALIDA';
      case TransactionTypeModel.adjust:
        return 'AJUSTE';
    }
  }
}

extension TransactionTypeModelMapperExtension on TransactionTypeModel {
  dynamic toValue() {
    TransactionTypeModelMapper.ensureInitialized();
    return MapperContainer.globals.toValue<TransactionTypeModel>(this);
  }
}

class TransactionModelMapper extends ClassMapperBase<TransactionModel> {
  TransactionModelMapper._();

  static TransactionModelMapper? _instance;
  static TransactionModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = TransactionModelMapper._());
      TransactionTypeModelMapper.ensureInitialized();
      TransactionItemModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'TransactionModel';

  static int? _$id(TransactionModel v) => v.id;
  static const Field<TransactionModel, int> _f$id = Field(
    'id',
    _$id,
    opt: true,
  );
  static DateTime? _$dateTime(TransactionModel v) => v.dateTime;
  static const Field<TransactionModel, DateTime> _f$dateTime = Field(
    'dateTime',
    _$dateTime,
    key: r'fecha',
    opt: true,
  );
  static TransactionTypeModel _$type(TransactionModel v) => v.type;
  static const Field<TransactionModel, TransactionTypeModel> _f$type = Field(
    'type',
    _$type,
    key: r'tipo_movimiento',
  );
  static String _$owner(TransactionModel v) => v.owner;
  static const Field<TransactionModel, String> _f$owner = Field(
    'owner',
    _$owner,
    key: r'responsable',
  );
  static List<TransactionItemModel>? _$items(TransactionModel v) => v.items;
  static const Field<TransactionModel, List<TransactionItemModel>> _f$items =
      Field('items', _$items, opt: true);

  @override
  final MappableFields<TransactionModel> fields = const {
    #id: _f$id,
    #dateTime: _f$dateTime,
    #type: _f$type,
    #owner: _f$owner,
    #items: _f$items,
  };

  static TransactionModel _instantiate(DecodingData data) {
    return TransactionModel(
      id: data.dec(_f$id),
      dateTime: data.dec(_f$dateTime),
      type: data.dec(_f$type),
      owner: data.dec(_f$owner),
      items: data.dec(_f$items),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static TransactionModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<TransactionModel>(map);
  }

  static TransactionModel fromJson(String json) {
    return ensureInitialized().decodeJson<TransactionModel>(json);
  }
}

mixin TransactionModelMappable {
  String toJson() {
    return TransactionModelMapper.ensureInitialized()
        .encodeJson<TransactionModel>(this as TransactionModel);
  }

  Map<String, dynamic> toMap() {
    return TransactionModelMapper.ensureInitialized()
        .encodeMap<TransactionModel>(this as TransactionModel);
  }

  TransactionModelCopyWith<TransactionModel, TransactionModel, TransactionModel>
  get copyWith =>
      _TransactionModelCopyWithImpl<TransactionModel, TransactionModel>(
        this as TransactionModel,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return TransactionModelMapper.ensureInitialized().stringifyValue(
      this as TransactionModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return TransactionModelMapper.ensureInitialized().equalsValue(
      this as TransactionModel,
      other,
    );
  }

  @override
  int get hashCode {
    return TransactionModelMapper.ensureInitialized().hashValue(
      this as TransactionModel,
    );
  }
}

extension TransactionModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, TransactionModel, $Out> {
  TransactionModelCopyWith<$R, TransactionModel, $Out>
  get $asTransactionModel =>
      $base.as((v, t, t2) => _TransactionModelCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class TransactionModelCopyWith<$R, $In extends TransactionModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<
    $R,
    TransactionItemModel,
    TransactionItemModelCopyWith<$R, TransactionItemModel, TransactionItemModel>
  >?
  get items;
  $R call({
    int? id,
    DateTime? dateTime,
    TransactionTypeModel? type,
    String? owner,
    List<TransactionItemModel>? items,
  });
  TransactionModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _TransactionModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, TransactionModel, $Out>
    implements TransactionModelCopyWith<$R, TransactionModel, $Out> {
  _TransactionModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<TransactionModel> $mapper =
      TransactionModelMapper.ensureInitialized();
  @override
  ListCopyWith<
    $R,
    TransactionItemModel,
    TransactionItemModelCopyWith<$R, TransactionItemModel, TransactionItemModel>
  >?
  get items => $value.items != null
      ? ListCopyWith(
          $value.items!,
          (v, t) => v.copyWith.$chain(t),
          (v) => call(items: v),
        )
      : null;
  @override
  $R call({
    Object? id = $none,
    Object? dateTime = $none,
    TransactionTypeModel? type,
    String? owner,
    Object? items = $none,
  }) => $apply(
    FieldCopyWithData({
      if (id != $none) #id: id,
      if (dateTime != $none) #dateTime: dateTime,
      if (type != null) #type: type,
      if (owner != null) #owner: owner,
      if (items != $none) #items: items,
    }),
  );
  @override
  TransactionModel $make(CopyWithData data) => TransactionModel(
    id: data.get(#id, or: $value.id),
    dateTime: data.get(#dateTime, or: $value.dateTime),
    type: data.get(#type, or: $value.type),
    owner: data.get(#owner, or: $value.owner),
    items: data.get(#items, or: $value.items),
  );

  @override
  TransactionModelCopyWith<$R2, TransactionModel, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _TransactionModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

class TransactionItemModelMapper extends ClassMapperBase<TransactionItemModel> {
  TransactionItemModelMapper._();

  static TransactionItemModelMapper? _instance;
  static TransactionItemModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = TransactionItemModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'TransactionItemModel';

  static int _$productId(TransactionItemModel v) => v.productId;
  static const Field<TransactionItemModel, int> _f$productId = Field(
    'productId',
    _$productId,
    key: r'producto_id',
  );
  static int _$quantity(TransactionItemModel v) => v.quantity;
  static const Field<TransactionItemModel, int> _f$quantity = Field(
    'quantity',
    _$quantity,
    key: r'cantidad',
  );

  @override
  final MappableFields<TransactionItemModel> fields = const {
    #productId: _f$productId,
    #quantity: _f$quantity,
  };

  static TransactionItemModel _instantiate(DecodingData data) {
    return TransactionItemModel(
      productId: data.dec(_f$productId),
      quantity: data.dec(_f$quantity),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static TransactionItemModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<TransactionItemModel>(map);
  }

  static TransactionItemModel fromJson(String json) {
    return ensureInitialized().decodeJson<TransactionItemModel>(json);
  }
}

mixin TransactionItemModelMappable {
  String toJson() {
    return TransactionItemModelMapper.ensureInitialized()
        .encodeJson<TransactionItemModel>(this as TransactionItemModel);
  }

  Map<String, dynamic> toMap() {
    return TransactionItemModelMapper.ensureInitialized()
        .encodeMap<TransactionItemModel>(this as TransactionItemModel);
  }

  TransactionItemModelCopyWith<
    TransactionItemModel,
    TransactionItemModel,
    TransactionItemModel
  >
  get copyWith =>
      _TransactionItemModelCopyWithImpl<
        TransactionItemModel,
        TransactionItemModel
      >(this as TransactionItemModel, $identity, $identity);
  @override
  String toString() {
    return TransactionItemModelMapper.ensureInitialized().stringifyValue(
      this as TransactionItemModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return TransactionItemModelMapper.ensureInitialized().equalsValue(
      this as TransactionItemModel,
      other,
    );
  }

  @override
  int get hashCode {
    return TransactionItemModelMapper.ensureInitialized().hashValue(
      this as TransactionItemModel,
    );
  }
}

extension TransactionItemModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, TransactionItemModel, $Out> {
  TransactionItemModelCopyWith<$R, TransactionItemModel, $Out>
  get $asTransactionItemModel => $base.as(
    (v, t, t2) => _TransactionItemModelCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class TransactionItemModelCopyWith<
  $R,
  $In extends TransactionItemModel,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({int? productId, int? quantity});
  TransactionItemModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _TransactionItemModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, TransactionItemModel, $Out>
    implements TransactionItemModelCopyWith<$R, TransactionItemModel, $Out> {
  _TransactionItemModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<TransactionItemModel> $mapper =
      TransactionItemModelMapper.ensureInitialized();
  @override
  $R call({int? productId, int? quantity}) => $apply(
    FieldCopyWithData({
      if (productId != null) #productId: productId,
      if (quantity != null) #quantity: quantity,
    }),
  );
  @override
  TransactionItemModel $make(CopyWithData data) => TransactionItemModel(
    productId: data.get(#productId, or: $value.productId),
    quantity: data.get(#quantity, or: $value.quantity),
  );

  @override
  TransactionItemModelCopyWith<$R2, TransactionItemModel, $Out2>
  $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _TransactionItemModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

