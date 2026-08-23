// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'transactions_state.dart';

class TransactionsStateMapper extends ClassMapperBase<TransactionsState> {
  TransactionsStateMapper._();

  static TransactionsStateMapper? _instance;
  static TransactionsStateMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = TransactionsStateMapper._());
      TransactionFormItemMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'TransactionsState';

  static bool _$isLoading(TransactionsState v) => v.isLoading;
  static const Field<TransactionsState, bool> _f$isLoading = Field(
    'isLoading',
    _$isLoading,
    opt: true,
    def: false,
  );
  static String _$transactionType(TransactionsState v) => v.transactionType;
  static const Field<TransactionsState, String> _f$transactionType = Field(
    'transactionType',
    _$transactionType,
    opt: true,
    def: 'in',
  );
  static String _$referenceNumber(TransactionsState v) => v.referenceNumber;
  static const Field<TransactionsState, String> _f$referenceNumber = Field(
    'referenceNumber',
    _$referenceNumber,
    opt: true,
    def: '',
  );
  static List<TransactionFormItem> _$items(TransactionsState v) => v.items;
  static const Field<TransactionsState, List<TransactionFormItem>> _f$items =
      Field('items', _$items, opt: true, def: const []);
  static String? _$errorMessage(TransactionsState v) => v.errorMessage;
  static const Field<TransactionsState, String> _f$errorMessage = Field(
    'errorMessage',
    _$errorMessage,
    opt: true,
  );

  @override
  final MappableFields<TransactionsState> fields = const {
    #isLoading: _f$isLoading,
    #transactionType: _f$transactionType,
    #referenceNumber: _f$referenceNumber,
    #items: _f$items,
    #errorMessage: _f$errorMessage,
  };

  static TransactionsState _instantiate(DecodingData data) {
    return TransactionsState(
      isLoading: data.dec(_f$isLoading),
      transactionType: data.dec(_f$transactionType),
      referenceNumber: data.dec(_f$referenceNumber),
      items: data.dec(_f$items),
      errorMessage: data.dec(_f$errorMessage),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static TransactionsState fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<TransactionsState>(map);
  }

  static TransactionsState fromJson(String json) {
    return ensureInitialized().decodeJson<TransactionsState>(json);
  }
}

mixin TransactionsStateMappable {
  String toJson() {
    return TransactionsStateMapper.ensureInitialized()
        .encodeJson<TransactionsState>(this as TransactionsState);
  }

  Map<String, dynamic> toMap() {
    return TransactionsStateMapper.ensureInitialized()
        .encodeMap<TransactionsState>(this as TransactionsState);
  }

  TransactionsStateCopyWith<
    TransactionsState,
    TransactionsState,
    TransactionsState
  >
  get copyWith =>
      _TransactionsStateCopyWithImpl<TransactionsState, TransactionsState>(
        this as TransactionsState,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return TransactionsStateMapper.ensureInitialized().stringifyValue(
      this as TransactionsState,
    );
  }

  @override
  bool operator ==(Object other) {
    return TransactionsStateMapper.ensureInitialized().equalsValue(
      this as TransactionsState,
      other,
    );
  }

  @override
  int get hashCode {
    return TransactionsStateMapper.ensureInitialized().hashValue(
      this as TransactionsState,
    );
  }
}

extension TransactionsStateValueCopy<$R, $Out>
    on ObjectCopyWith<$R, TransactionsState, $Out> {
  TransactionsStateCopyWith<$R, TransactionsState, $Out>
  get $asTransactionsState => $base.as(
    (v, t, t2) => _TransactionsStateCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class TransactionsStateCopyWith<
  $R,
  $In extends TransactionsState,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<
    $R,
    TransactionFormItem,
    TransactionFormItemCopyWith<$R, TransactionFormItem, TransactionFormItem>
  >
  get items;
  $R call({
    bool? isLoading,
    String? transactionType,
    String? referenceNumber,
    List<TransactionFormItem>? items,
    String? errorMessage,
  });
  TransactionsStateCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _TransactionsStateCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, TransactionsState, $Out>
    implements TransactionsStateCopyWith<$R, TransactionsState, $Out> {
  _TransactionsStateCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<TransactionsState> $mapper =
      TransactionsStateMapper.ensureInitialized();
  @override
  ListCopyWith<
    $R,
    TransactionFormItem,
    TransactionFormItemCopyWith<$R, TransactionFormItem, TransactionFormItem>
  >
  get items => ListCopyWith(
    $value.items,
    (v, t) => v.copyWith.$chain(t),
    (v) => call(items: v),
  );
  @override
  $R call({
    bool? isLoading,
    String? transactionType,
    String? referenceNumber,
    List<TransactionFormItem>? items,
    Object? errorMessage = $none,
  }) => $apply(
    FieldCopyWithData({
      if (isLoading != null) #isLoading: isLoading,
      if (transactionType != null) #transactionType: transactionType,
      if (referenceNumber != null) #referenceNumber: referenceNumber,
      if (items != null) #items: items,
      if (errorMessage != $none) #errorMessage: errorMessage,
    }),
  );
  @override
  TransactionsState $make(CopyWithData data) => TransactionsState(
    isLoading: data.get(#isLoading, or: $value.isLoading),
    transactionType: data.get(#transactionType, or: $value.transactionType),
    referenceNumber: data.get(#referenceNumber, or: $value.referenceNumber),
    items: data.get(#items, or: $value.items),
    errorMessage: data.get(#errorMessage, or: $value.errorMessage),
  );

  @override
  TransactionsStateCopyWith<$R2, TransactionsState, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _TransactionsStateCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

