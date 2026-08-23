// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'transaction.dart';

class TransactionMapper extends ClassMapperBase<Transaction> {
  TransactionMapper._();

  static TransactionMapper? _instance;
  static TransactionMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = TransactionMapper._());
      TransactionItemMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'Transaction';

  static int? _$id(Transaction v) => v.id;
  static const Field<Transaction, int> _f$id = Field('id', _$id, opt: true);
  static DateTime? _$dateTime(Transaction v) => v.dateTime;
  static const Field<Transaction, DateTime> _f$dateTime = Field(
    'dateTime',
    _$dateTime,
    opt: true,
  );
  static TransactionType _$type(Transaction v) => v.type;
  static const Field<Transaction, TransactionType> _f$type = Field(
    'type',
    _$type,
  );
  static String _$owner(Transaction v) => v.owner;
  static const Field<Transaction, String> _f$owner = Field('owner', _$owner);
  static List<TransactionItem>? _$items(Transaction v) => v.items;
  static const Field<Transaction, List<TransactionItem>> _f$items = Field(
    'items',
    _$items,
    opt: true,
  );

  @override
  final MappableFields<Transaction> fields = const {
    #id: _f$id,
    #dateTime: _f$dateTime,
    #type: _f$type,
    #owner: _f$owner,
    #items: _f$items,
  };

  static Transaction _instantiate(DecodingData data) {
    return Transaction(
      id: data.dec(_f$id),
      dateTime: data.dec(_f$dateTime),
      type: data.dec(_f$type),
      owner: data.dec(_f$owner),
      items: data.dec(_f$items),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static Transaction fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<Transaction>(map);
  }

  static Transaction fromJson(String json) {
    return ensureInitialized().decodeJson<Transaction>(json);
  }
}

mixin TransactionMappable {
  String toJson() {
    return TransactionMapper.ensureInitialized().encodeJson<Transaction>(
      this as Transaction,
    );
  }

  Map<String, dynamic> toMap() {
    return TransactionMapper.ensureInitialized().encodeMap<Transaction>(
      this as Transaction,
    );
  }

  TransactionCopyWith<Transaction, Transaction, Transaction> get copyWith =>
      _TransactionCopyWithImpl<Transaction, Transaction>(
        this as Transaction,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return TransactionMapper.ensureInitialized().stringifyValue(
      this as Transaction,
    );
  }

  @override
  bool operator ==(Object other) {
    return TransactionMapper.ensureInitialized().equalsValue(
      this as Transaction,
      other,
    );
  }

  @override
  int get hashCode {
    return TransactionMapper.ensureInitialized().hashValue(this as Transaction);
  }
}

extension TransactionValueCopy<$R, $Out>
    on ObjectCopyWith<$R, Transaction, $Out> {
  TransactionCopyWith<$R, Transaction, $Out> get $asTransaction =>
      $base.as((v, t, t2) => _TransactionCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class TransactionCopyWith<$R, $In extends Transaction, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<
    $R,
    TransactionItem,
    TransactionItemCopyWith<$R, TransactionItem, TransactionItem>
  >?
  get items;
  $R call({
    int? id,
    DateTime? dateTime,
    TransactionType? type,
    String? owner,
    List<TransactionItem>? items,
  });
  TransactionCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _TransactionCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, Transaction, $Out>
    implements TransactionCopyWith<$R, Transaction, $Out> {
  _TransactionCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<Transaction> $mapper =
      TransactionMapper.ensureInitialized();
  @override
  ListCopyWith<
    $R,
    TransactionItem,
    TransactionItemCopyWith<$R, TransactionItem, TransactionItem>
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
    TransactionType? type,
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
  Transaction $make(CopyWithData data) => Transaction(
    id: data.get(#id, or: $value.id),
    dateTime: data.get(#dateTime, or: $value.dateTime),
    type: data.get(#type, or: $value.type),
    owner: data.get(#owner, or: $value.owner),
    items: data.get(#items, or: $value.items),
  );

  @override
  TransactionCopyWith<$R2, Transaction, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _TransactionCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

class TransactionItemMapper extends ClassMapperBase<TransactionItem> {
  TransactionItemMapper._();

  static TransactionItemMapper? _instance;
  static TransactionItemMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = TransactionItemMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'TransactionItem';

  static int _$productId(TransactionItem v) => v.productId;
  static const Field<TransactionItem, int> _f$productId = Field(
    'productId',
    _$productId,
  );
  static int _$quantity(TransactionItem v) => v.quantity;
  static const Field<TransactionItem, int> _f$quantity = Field(
    'quantity',
    _$quantity,
  );

  @override
  final MappableFields<TransactionItem> fields = const {
    #productId: _f$productId,
    #quantity: _f$quantity,
  };

  static TransactionItem _instantiate(DecodingData data) {
    return TransactionItem(
      productId: data.dec(_f$productId),
      quantity: data.dec(_f$quantity),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static TransactionItem fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<TransactionItem>(map);
  }

  static TransactionItem fromJson(String json) {
    return ensureInitialized().decodeJson<TransactionItem>(json);
  }
}

mixin TransactionItemMappable {
  String toJson() {
    return TransactionItemMapper.ensureInitialized()
        .encodeJson<TransactionItem>(this as TransactionItem);
  }

  Map<String, dynamic> toMap() {
    return TransactionItemMapper.ensureInitialized().encodeMap<TransactionItem>(
      this as TransactionItem,
    );
  }

  TransactionItemCopyWith<TransactionItem, TransactionItem, TransactionItem>
  get copyWith =>
      _TransactionItemCopyWithImpl<TransactionItem, TransactionItem>(
        this as TransactionItem,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return TransactionItemMapper.ensureInitialized().stringifyValue(
      this as TransactionItem,
    );
  }

  @override
  bool operator ==(Object other) {
    return TransactionItemMapper.ensureInitialized().equalsValue(
      this as TransactionItem,
      other,
    );
  }

  @override
  int get hashCode {
    return TransactionItemMapper.ensureInitialized().hashValue(
      this as TransactionItem,
    );
  }
}

extension TransactionItemValueCopy<$R, $Out>
    on ObjectCopyWith<$R, TransactionItem, $Out> {
  TransactionItemCopyWith<$R, TransactionItem, $Out> get $asTransactionItem =>
      $base.as((v, t, t2) => _TransactionItemCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class TransactionItemCopyWith<$R, $In extends TransactionItem, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({int? productId, int? quantity});
  TransactionItemCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _TransactionItemCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, TransactionItem, $Out>
    implements TransactionItemCopyWith<$R, TransactionItem, $Out> {
  _TransactionItemCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<TransactionItem> $mapper =
      TransactionItemMapper.ensureInitialized();
  @override
  $R call({int? productId, int? quantity}) => $apply(
    FieldCopyWithData({
      if (productId != null) #productId: productId,
      if (quantity != null) #quantity: quantity,
    }),
  );
  @override
  TransactionItem $make(CopyWithData data) => TransactionItem(
    productId: data.get(#productId, or: $value.productId),
    quantity: data.get(#quantity, or: $value.quantity),
  );

  @override
  TransactionItemCopyWith<$R2, TransactionItem, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _TransactionItemCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

