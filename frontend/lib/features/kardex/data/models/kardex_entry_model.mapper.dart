// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'kardex_entry_model.dart';

class KardexEntryModelMapper extends ClassMapperBase<KardexEntryModel> {
  KardexEntryModelMapper._();

  static KardexEntryModelMapper? _instance;
  static KardexEntryModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = KardexEntryModelMapper._());
      TransactionTypeModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'KardexEntryModel';

  static DateTime _$dateTime(KardexEntryModel v) => v.dateTime;
  static const Field<KardexEntryModel, DateTime> _f$dateTime = Field(
    'dateTime',
    _$dateTime,
    key: r'fecha',
  );
  static TransactionTypeModel _$type(KardexEntryModel v) => v.type;
  static const Field<KardexEntryModel, TransactionTypeModel> _f$type = Field(
    'type',
    _$type,
    key: r'tipo_movimiento',
  );
  static String _$user(KardexEntryModel v) => v.user;
  static const Field<KardexEntryModel, String> _f$user = Field(
    'user',
    _$user,
    key: r'responsable',
  );
  static int _$quantity(KardexEntryModel v) => v.quantity;
  static const Field<KardexEntryModel, int> _f$quantity = Field(
    'quantity',
    _$quantity,
    key: r'cantidad',
  );

  @override
  final MappableFields<KardexEntryModel> fields = const {
    #dateTime: _f$dateTime,
    #type: _f$type,
    #user: _f$user,
    #quantity: _f$quantity,
  };

  static KardexEntryModel _instantiate(DecodingData data) {
    return KardexEntryModel(
      dateTime: data.dec(_f$dateTime),
      type: data.dec(_f$type),
      user: data.dec(_f$user),
      quantity: data.dec(_f$quantity),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static KardexEntryModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<KardexEntryModel>(map);
  }

  static KardexEntryModel fromJson(String json) {
    return ensureInitialized().decodeJson<KardexEntryModel>(json);
  }
}

mixin KardexEntryModelMappable {
  String toJson() {
    return KardexEntryModelMapper.ensureInitialized()
        .encodeJson<KardexEntryModel>(this as KardexEntryModel);
  }

  Map<String, dynamic> toMap() {
    return KardexEntryModelMapper.ensureInitialized()
        .encodeMap<KardexEntryModel>(this as KardexEntryModel);
  }

  KardexEntryModelCopyWith<KardexEntryModel, KardexEntryModel, KardexEntryModel>
  get copyWith =>
      _KardexEntryModelCopyWithImpl<KardexEntryModel, KardexEntryModel>(
        this as KardexEntryModel,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return KardexEntryModelMapper.ensureInitialized().stringifyValue(
      this as KardexEntryModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return KardexEntryModelMapper.ensureInitialized().equalsValue(
      this as KardexEntryModel,
      other,
    );
  }

  @override
  int get hashCode {
    return KardexEntryModelMapper.ensureInitialized().hashValue(
      this as KardexEntryModel,
    );
  }
}

extension KardexEntryModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, KardexEntryModel, $Out> {
  KardexEntryModelCopyWith<$R, KardexEntryModel, $Out>
  get $asKardexEntryModel =>
      $base.as((v, t, t2) => _KardexEntryModelCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class KardexEntryModelCopyWith<$R, $In extends KardexEntryModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    DateTime? dateTime,
    TransactionTypeModel? type,
    String? user,
    int? quantity,
  });
  KardexEntryModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _KardexEntryModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, KardexEntryModel, $Out>
    implements KardexEntryModelCopyWith<$R, KardexEntryModel, $Out> {
  _KardexEntryModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<KardexEntryModel> $mapper =
      KardexEntryModelMapper.ensureInitialized();
  @override
  $R call({
    DateTime? dateTime,
    TransactionTypeModel? type,
    String? user,
    int? quantity,
  }) => $apply(
    FieldCopyWithData({
      if (dateTime != null) #dateTime: dateTime,
      if (type != null) #type: type,
      if (user != null) #user: user,
      if (quantity != null) #quantity: quantity,
    }),
  );
  @override
  KardexEntryModel $make(CopyWithData data) => KardexEntryModel(
    dateTime: data.get(#dateTime, or: $value.dateTime),
    type: data.get(#type, or: $value.type),
    user: data.get(#user, or: $value.user),
    quantity: data.get(#quantity, or: $value.quantity),
  );

  @override
  KardexEntryModelCopyWith<$R2, KardexEntryModel, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _KardexEntryModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

