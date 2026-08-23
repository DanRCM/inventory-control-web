// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'kardex_entry.dart';

class KardexEntryMapper extends ClassMapperBase<KardexEntry> {
  KardexEntryMapper._();

  static KardexEntryMapper? _instance;
  static KardexEntryMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = KardexEntryMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'KardexEntry';

  static DateTime _$dateTime(KardexEntry v) => v.dateTime;
  static const Field<KardexEntry, DateTime> _f$dateTime = Field(
    'dateTime',
    _$dateTime,
  );
  static TransactionType _$type(KardexEntry v) => v.type;
  static const Field<KardexEntry, TransactionType> _f$type = Field(
    'type',
    _$type,
  );
  static String _$user(KardexEntry v) => v.user;
  static const Field<KardexEntry, String> _f$user = Field('user', _$user);
  static int _$quantity(KardexEntry v) => v.quantity;
  static const Field<KardexEntry, int> _f$quantity = Field(
    'quantity',
    _$quantity,
  );

  @override
  final MappableFields<KardexEntry> fields = const {
    #dateTime: _f$dateTime,
    #type: _f$type,
    #user: _f$user,
    #quantity: _f$quantity,
  };

  static KardexEntry _instantiate(DecodingData data) {
    return KardexEntry(
      dateTime: data.dec(_f$dateTime),
      type: data.dec(_f$type),
      user: data.dec(_f$user),
      quantity: data.dec(_f$quantity),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static KardexEntry fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<KardexEntry>(map);
  }

  static KardexEntry fromJson(String json) {
    return ensureInitialized().decodeJson<KardexEntry>(json);
  }
}

mixin KardexEntryMappable {
  String toJson() {
    return KardexEntryMapper.ensureInitialized().encodeJson<KardexEntry>(
      this as KardexEntry,
    );
  }

  Map<String, dynamic> toMap() {
    return KardexEntryMapper.ensureInitialized().encodeMap<KardexEntry>(
      this as KardexEntry,
    );
  }

  KardexEntryCopyWith<KardexEntry, KardexEntry, KardexEntry> get copyWith =>
      _KardexEntryCopyWithImpl<KardexEntry, KardexEntry>(
        this as KardexEntry,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return KardexEntryMapper.ensureInitialized().stringifyValue(
      this as KardexEntry,
    );
  }

  @override
  bool operator ==(Object other) {
    return KardexEntryMapper.ensureInitialized().equalsValue(
      this as KardexEntry,
      other,
    );
  }

  @override
  int get hashCode {
    return KardexEntryMapper.ensureInitialized().hashValue(this as KardexEntry);
  }
}

extension KardexEntryValueCopy<$R, $Out>
    on ObjectCopyWith<$R, KardexEntry, $Out> {
  KardexEntryCopyWith<$R, KardexEntry, $Out> get $asKardexEntry =>
      $base.as((v, t, t2) => _KardexEntryCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class KardexEntryCopyWith<$R, $In extends KardexEntry, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    DateTime? dateTime,
    TransactionType? type,
    String? user,
    int? quantity,
  });
  KardexEntryCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _KardexEntryCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, KardexEntry, $Out>
    implements KardexEntryCopyWith<$R, KardexEntry, $Out> {
  _KardexEntryCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<KardexEntry> $mapper =
      KardexEntryMapper.ensureInitialized();
  @override
  $R call({
    DateTime? dateTime,
    TransactionType? type,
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
  KardexEntry $make(CopyWithData data) => KardexEntry(
    dateTime: data.get(#dateTime, or: $value.dateTime),
    type: data.get(#type, or: $value.type),
    user: data.get(#user, or: $value.user),
    quantity: data.get(#quantity, or: $value.quantity),
  );

  @override
  KardexEntryCopyWith<$R2, KardexEntry, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _KardexEntryCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

