// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'recent_activity.dart';

class RecentActivityMapper extends ClassMapperBase<RecentActivity> {
  RecentActivityMapper._();

  static RecentActivityMapper? _instance;
  static RecentActivityMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = RecentActivityMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'RecentActivity';

  static String _$productName(RecentActivity v) => v.productName;
  static const Field<RecentActivity, String> _f$productName = Field(
    'productName',
    _$productName,
  );
  static TransactionType _$type(RecentActivity v) => v.type;
  static const Field<RecentActivity, TransactionType> _f$type = Field(
    'type',
    _$type,
  );
  static String _$quantity(RecentActivity v) => v.quantity;
  static const Field<RecentActivity, String> _f$quantity = Field(
    'quantity',
    _$quantity,
  );
  static String _$userName(RecentActivity v) => v.userName;
  static const Field<RecentActivity, String> _f$userName = Field(
    'userName',
    _$userName,
  );
  static String _$timeAgo(RecentActivity v) => v.timeAgo;
  static const Field<RecentActivity, String> _f$timeAgo = Field(
    'timeAgo',
    _$timeAgo,
  );

  @override
  final MappableFields<RecentActivity> fields = const {
    #productName: _f$productName,
    #type: _f$type,
    #quantity: _f$quantity,
    #userName: _f$userName,
    #timeAgo: _f$timeAgo,
  };

  static RecentActivity _instantiate(DecodingData data) {
    return RecentActivity(
      productName: data.dec(_f$productName),
      type: data.dec(_f$type),
      quantity: data.dec(_f$quantity),
      userName: data.dec(_f$userName),
      timeAgo: data.dec(_f$timeAgo),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static RecentActivity fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<RecentActivity>(map);
  }

  static RecentActivity fromJson(String json) {
    return ensureInitialized().decodeJson<RecentActivity>(json);
  }
}

mixin RecentActivityMappable {
  String toJson() {
    return RecentActivityMapper.ensureInitialized().encodeJson<RecentActivity>(
      this as RecentActivity,
    );
  }

  Map<String, dynamic> toMap() {
    return RecentActivityMapper.ensureInitialized().encodeMap<RecentActivity>(
      this as RecentActivity,
    );
  }

  RecentActivityCopyWith<RecentActivity, RecentActivity, RecentActivity>
  get copyWith => _RecentActivityCopyWithImpl<RecentActivity, RecentActivity>(
    this as RecentActivity,
    $identity,
    $identity,
  );
  @override
  String toString() {
    return RecentActivityMapper.ensureInitialized().stringifyValue(
      this as RecentActivity,
    );
  }

  @override
  bool operator ==(Object other) {
    return RecentActivityMapper.ensureInitialized().equalsValue(
      this as RecentActivity,
      other,
    );
  }

  @override
  int get hashCode {
    return RecentActivityMapper.ensureInitialized().hashValue(
      this as RecentActivity,
    );
  }
}

extension RecentActivityValueCopy<$R, $Out>
    on ObjectCopyWith<$R, RecentActivity, $Out> {
  RecentActivityCopyWith<$R, RecentActivity, $Out> get $asRecentActivity =>
      $base.as((v, t, t2) => _RecentActivityCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class RecentActivityCopyWith<$R, $In extends RecentActivity, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    String? productName,
    TransactionType? type,
    String? quantity,
    String? userName,
    String? timeAgo,
  });
  RecentActivityCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _RecentActivityCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, RecentActivity, $Out>
    implements RecentActivityCopyWith<$R, RecentActivity, $Out> {
  _RecentActivityCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<RecentActivity> $mapper =
      RecentActivityMapper.ensureInitialized();
  @override
  $R call({
    String? productName,
    TransactionType? type,
    String? quantity,
    String? userName,
    String? timeAgo,
  }) => $apply(
    FieldCopyWithData({
      if (productName != null) #productName: productName,
      if (type != null) #type: type,
      if (quantity != null) #quantity: quantity,
      if (userName != null) #userName: userName,
      if (timeAgo != null) #timeAgo: timeAgo,
    }),
  );
  @override
  RecentActivity $make(CopyWithData data) => RecentActivity(
    productName: data.get(#productName, or: $value.productName),
    type: data.get(#type, or: $value.type),
    quantity: data.get(#quantity, or: $value.quantity),
    userName: data.get(#userName, or: $value.userName),
    timeAgo: data.get(#timeAgo, or: $value.timeAgo),
  );

  @override
  RecentActivityCopyWith<$R2, RecentActivity, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _RecentActivityCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

