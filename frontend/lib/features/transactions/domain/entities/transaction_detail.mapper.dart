// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'transaction_detail.dart';

class TransactionDetailMapper extends ClassMapperBase<TransactionDetail> {
  TransactionDetailMapper._();

  static TransactionDetailMapper? _instance;
  static TransactionDetailMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = TransactionDetailMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'TransactionDetail';

  static int _$id(TransactionDetail v) => v.id;
  static const Field<TransactionDetail, int> _f$id = Field('id', _$id);
  static int _$transactionId(TransactionDetail v) => v.transactionId;
  static const Field<TransactionDetail, int> _f$transactionId = Field(
    'transactionId',
    _$transactionId,
  );
  static int _$productId(TransactionDetail v) => v.productId;
  static const Field<TransactionDetail, int> _f$productId = Field(
    'productId',
    _$productId,
  );
  static int _$quantity(TransactionDetail v) => v.quantity;
  static const Field<TransactionDetail, int> _f$quantity = Field(
    'quantity',
    _$quantity,
  );

  @override
  final MappableFields<TransactionDetail> fields = const {
    #id: _f$id,
    #transactionId: _f$transactionId,
    #productId: _f$productId,
    #quantity: _f$quantity,
  };

  static TransactionDetail _instantiate(DecodingData data) {
    return TransactionDetail(
      id: data.dec(_f$id),
      transactionId: data.dec(_f$transactionId),
      productId: data.dec(_f$productId),
      quantity: data.dec(_f$quantity),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static TransactionDetail fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<TransactionDetail>(map);
  }

  static TransactionDetail fromJson(String json) {
    return ensureInitialized().decodeJson<TransactionDetail>(json);
  }
}

mixin TransactionDetailMappable {
  String toJson() {
    return TransactionDetailMapper.ensureInitialized()
        .encodeJson<TransactionDetail>(this as TransactionDetail);
  }

  Map<String, dynamic> toMap() {
    return TransactionDetailMapper.ensureInitialized()
        .encodeMap<TransactionDetail>(this as TransactionDetail);
  }

  TransactionDetailCopyWith<
    TransactionDetail,
    TransactionDetail,
    TransactionDetail
  >
  get copyWith =>
      _TransactionDetailCopyWithImpl<TransactionDetail, TransactionDetail>(
        this as TransactionDetail,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return TransactionDetailMapper.ensureInitialized().stringifyValue(
      this as TransactionDetail,
    );
  }

  @override
  bool operator ==(Object other) {
    return TransactionDetailMapper.ensureInitialized().equalsValue(
      this as TransactionDetail,
      other,
    );
  }

  @override
  int get hashCode {
    return TransactionDetailMapper.ensureInitialized().hashValue(
      this as TransactionDetail,
    );
  }
}

extension TransactionDetailValueCopy<$R, $Out>
    on ObjectCopyWith<$R, TransactionDetail, $Out> {
  TransactionDetailCopyWith<$R, TransactionDetail, $Out>
  get $asTransactionDetail => $base.as(
    (v, t, t2) => _TransactionDetailCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class TransactionDetailCopyWith<
  $R,
  $In extends TransactionDetail,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({int? id, int? transactionId, int? productId, int? quantity});
  TransactionDetailCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _TransactionDetailCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, TransactionDetail, $Out>
    implements TransactionDetailCopyWith<$R, TransactionDetail, $Out> {
  _TransactionDetailCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<TransactionDetail> $mapper =
      TransactionDetailMapper.ensureInitialized();
  @override
  $R call({int? id, int? transactionId, int? productId, int? quantity}) =>
      $apply(
        FieldCopyWithData({
          if (id != null) #id: id,
          if (transactionId != null) #transactionId: transactionId,
          if (productId != null) #productId: productId,
          if (quantity != null) #quantity: quantity,
        }),
      );
  @override
  TransactionDetail $make(CopyWithData data) => TransactionDetail(
    id: data.get(#id, or: $value.id),
    transactionId: data.get(#transactionId, or: $value.transactionId),
    productId: data.get(#productId, or: $value.productId),
    quantity: data.get(#quantity, or: $value.quantity),
  );

  @override
  TransactionDetailCopyWith<$R2, TransactionDetail, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _TransactionDetailCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

