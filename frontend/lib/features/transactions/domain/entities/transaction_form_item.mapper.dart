// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'transaction_form_item.dart';

class TransactionFormItemMapper extends ClassMapperBase<TransactionFormItem> {
  TransactionFormItemMapper._();

  static TransactionFormItemMapper? _instance;
  static TransactionFormItemMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = TransactionFormItemMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'TransactionFormItem';

  static int? _$productId(TransactionFormItem v) => v.productId;
  static const Field<TransactionFormItem, int> _f$productId = Field(
    'productId',
    _$productId,
    opt: true,
  );
  static String _$productName(TransactionFormItem v) => v.productName;
  static const Field<TransactionFormItem, String> _f$productName = Field(
    'productName',
    _$productName,
    opt: true,
    def: '',
  );
  static int _$currentStock(TransactionFormItem v) => v.currentStock;
  static const Field<TransactionFormItem, int> _f$currentStock = Field(
    'currentStock',
    _$currentStock,
    opt: true,
    def: 0,
  );
  static int _$quantity(TransactionFormItem v) => v.quantity;
  static const Field<TransactionFormItem, int> _f$quantity = Field(
    'quantity',
    _$quantity,
    opt: true,
    def: 0,
  );
  static int _$newBalance(TransactionFormItem v) => v.newBalance;
  static const Field<TransactionFormItem, int> _f$newBalance = Field(
    'newBalance',
    _$newBalance,
    opt: true,
    def: 0,
  );

  @override
  final MappableFields<TransactionFormItem> fields = const {
    #productId: _f$productId,
    #productName: _f$productName,
    #currentStock: _f$currentStock,
    #quantity: _f$quantity,
    #newBalance: _f$newBalance,
  };

  static TransactionFormItem _instantiate(DecodingData data) {
    return TransactionFormItem(
      productId: data.dec(_f$productId),
      productName: data.dec(_f$productName),
      currentStock: data.dec(_f$currentStock),
      quantity: data.dec(_f$quantity),
      newBalance: data.dec(_f$newBalance),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static TransactionFormItem fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<TransactionFormItem>(map);
  }

  static TransactionFormItem fromJson(String json) {
    return ensureInitialized().decodeJson<TransactionFormItem>(json);
  }
}

mixin TransactionFormItemMappable {
  String toJson() {
    return TransactionFormItemMapper.ensureInitialized()
        .encodeJson<TransactionFormItem>(this as TransactionFormItem);
  }

  Map<String, dynamic> toMap() {
    return TransactionFormItemMapper.ensureInitialized()
        .encodeMap<TransactionFormItem>(this as TransactionFormItem);
  }

  TransactionFormItemCopyWith<
    TransactionFormItem,
    TransactionFormItem,
    TransactionFormItem
  >
  get copyWith =>
      _TransactionFormItemCopyWithImpl<
        TransactionFormItem,
        TransactionFormItem
      >(this as TransactionFormItem, $identity, $identity);
  @override
  String toString() {
    return TransactionFormItemMapper.ensureInitialized().stringifyValue(
      this as TransactionFormItem,
    );
  }

  @override
  bool operator ==(Object other) {
    return TransactionFormItemMapper.ensureInitialized().equalsValue(
      this as TransactionFormItem,
      other,
    );
  }

  @override
  int get hashCode {
    return TransactionFormItemMapper.ensureInitialized().hashValue(
      this as TransactionFormItem,
    );
  }
}

extension TransactionFormItemValueCopy<$R, $Out>
    on ObjectCopyWith<$R, TransactionFormItem, $Out> {
  TransactionFormItemCopyWith<$R, TransactionFormItem, $Out>
  get $asTransactionFormItem => $base.as(
    (v, t, t2) => _TransactionFormItemCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class TransactionFormItemCopyWith<
  $R,
  $In extends TransactionFormItem,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    int? productId,
    String? productName,
    int? currentStock,
    int? quantity,
    int? newBalance,
  });
  TransactionFormItemCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _TransactionFormItemCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, TransactionFormItem, $Out>
    implements TransactionFormItemCopyWith<$R, TransactionFormItem, $Out> {
  _TransactionFormItemCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<TransactionFormItem> $mapper =
      TransactionFormItemMapper.ensureInitialized();
  @override
  $R call({
    Object? productId = $none,
    String? productName,
    int? currentStock,
    int? quantity,
    int? newBalance,
  }) => $apply(
    FieldCopyWithData({
      if (productId != $none) #productId: productId,
      if (productName != null) #productName: productName,
      if (currentStock != null) #currentStock: currentStock,
      if (quantity != null) #quantity: quantity,
      if (newBalance != null) #newBalance: newBalance,
    }),
  );
  @override
  TransactionFormItem $make(CopyWithData data) => TransactionFormItem(
    productId: data.get(#productId, or: $value.productId),
    productName: data.get(#productName, or: $value.productName),
    currentStock: data.get(#currentStock, or: $value.currentStock),
    quantity: data.get(#quantity, or: $value.quantity),
    newBalance: data.get(#newBalance, or: $value.newBalance),
  );

  @override
  TransactionFormItemCopyWith<$R2, TransactionFormItem, $Out2>
  $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _TransactionFormItemCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

