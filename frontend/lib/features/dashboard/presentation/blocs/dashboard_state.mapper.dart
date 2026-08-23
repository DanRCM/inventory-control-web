// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'dashboard_state.dart';

class DashboardStateMapper extends ClassMapperBase<DashboardState> {
  DashboardStateMapper._();

  static DashboardStateMapper? _instance;
  static DashboardStateMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = DashboardStateMapper._());
      RecentActivityMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'DashboardState';

  static bool _$isLoading(DashboardState v) => v.isLoading;
  static const Field<DashboardState, bool> _f$isLoading = Field(
    'isLoading',
    _$isLoading,
    opt: true,
    def: false,
  );
  static int _$totalItems(DashboardState v) => v.totalItems;
  static const Field<DashboardState, int> _f$totalItems = Field(
    'totalItems',
    _$totalItems,
    opt: true,
    def: 0,
  );
  static int _$lowStockAlerts(DashboardState v) => v.lowStockAlerts;
  static const Field<DashboardState, int> _f$lowStockAlerts = Field(
    'lowStockAlerts',
    _$lowStockAlerts,
    opt: true,
    def: 0,
  );
  static double _$totalValue(DashboardState v) => v.totalValue;
  static const Field<DashboardState, double> _f$totalValue = Field(
    'totalValue',
    _$totalValue,
    opt: true,
    def: 0.0,
  );
  static List<RecentActivity> _$recentActivities(DashboardState v) =>
      v.recentActivities;
  static const Field<DashboardState, List<RecentActivity>> _f$recentActivities =
      Field('recentActivities', _$recentActivities, opt: true, def: const []);
  static List<double> _$weeklyTrends(DashboardState v) => v.weeklyTrends;
  static const Field<DashboardState, List<double>> _f$weeklyTrends = Field(
    'weeklyTrends',
    _$weeklyTrends,
    opt: true,
    def: const [],
  );

  @override
  final MappableFields<DashboardState> fields = const {
    #isLoading: _f$isLoading,
    #totalItems: _f$totalItems,
    #lowStockAlerts: _f$lowStockAlerts,
    #totalValue: _f$totalValue,
    #recentActivities: _f$recentActivities,
    #weeklyTrends: _f$weeklyTrends,
  };

  static DashboardState _instantiate(DecodingData data) {
    return DashboardState(
      isLoading: data.dec(_f$isLoading),
      totalItems: data.dec(_f$totalItems),
      lowStockAlerts: data.dec(_f$lowStockAlerts),
      totalValue: data.dec(_f$totalValue),
      recentActivities: data.dec(_f$recentActivities),
      weeklyTrends: data.dec(_f$weeklyTrends),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static DashboardState fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<DashboardState>(map);
  }

  static DashboardState fromJson(String json) {
    return ensureInitialized().decodeJson<DashboardState>(json);
  }
}

mixin DashboardStateMappable {
  String toJson() {
    return DashboardStateMapper.ensureInitialized().encodeJson<DashboardState>(
      this as DashboardState,
    );
  }

  Map<String, dynamic> toMap() {
    return DashboardStateMapper.ensureInitialized().encodeMap<DashboardState>(
      this as DashboardState,
    );
  }

  DashboardStateCopyWith<DashboardState, DashboardState, DashboardState>
  get copyWith => _DashboardStateCopyWithImpl<DashboardState, DashboardState>(
    this as DashboardState,
    $identity,
    $identity,
  );
  @override
  String toString() {
    return DashboardStateMapper.ensureInitialized().stringifyValue(
      this as DashboardState,
    );
  }

  @override
  bool operator ==(Object other) {
    return DashboardStateMapper.ensureInitialized().equalsValue(
      this as DashboardState,
      other,
    );
  }

  @override
  int get hashCode {
    return DashboardStateMapper.ensureInitialized().hashValue(
      this as DashboardState,
    );
  }
}

extension DashboardStateValueCopy<$R, $Out>
    on ObjectCopyWith<$R, DashboardState, $Out> {
  DashboardStateCopyWith<$R, DashboardState, $Out> get $asDashboardState =>
      $base.as((v, t, t2) => _DashboardStateCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class DashboardStateCopyWith<$R, $In extends DashboardState, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<
    $R,
    RecentActivity,
    RecentActivityCopyWith<$R, RecentActivity, RecentActivity>
  >
  get recentActivities;
  ListCopyWith<$R, double, ObjectCopyWith<$R, double, double>> get weeklyTrends;
  $R call({
    bool? isLoading,
    int? totalItems,
    int? lowStockAlerts,
    double? totalValue,
    List<RecentActivity>? recentActivities,
    List<double>? weeklyTrends,
  });
  DashboardStateCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _DashboardStateCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, DashboardState, $Out>
    implements DashboardStateCopyWith<$R, DashboardState, $Out> {
  _DashboardStateCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<DashboardState> $mapper =
      DashboardStateMapper.ensureInitialized();
  @override
  ListCopyWith<
    $R,
    RecentActivity,
    RecentActivityCopyWith<$R, RecentActivity, RecentActivity>
  >
  get recentActivities => ListCopyWith(
    $value.recentActivities,
    (v, t) => v.copyWith.$chain(t),
    (v) => call(recentActivities: v),
  );
  @override
  ListCopyWith<$R, double, ObjectCopyWith<$R, double, double>>
  get weeklyTrends => ListCopyWith(
    $value.weeklyTrends,
    (v, t) => ObjectCopyWith(v, $identity, t),
    (v) => call(weeklyTrends: v),
  );
  @override
  $R call({
    bool? isLoading,
    int? totalItems,
    int? lowStockAlerts,
    double? totalValue,
    List<RecentActivity>? recentActivities,
    List<double>? weeklyTrends,
  }) => $apply(
    FieldCopyWithData({
      if (isLoading != null) #isLoading: isLoading,
      if (totalItems != null) #totalItems: totalItems,
      if (lowStockAlerts != null) #lowStockAlerts: lowStockAlerts,
      if (totalValue != null) #totalValue: totalValue,
      if (recentActivities != null) #recentActivities: recentActivities,
      if (weeklyTrends != null) #weeklyTrends: weeklyTrends,
    }),
  );
  @override
  DashboardState $make(CopyWithData data) => DashboardState(
    isLoading: data.get(#isLoading, or: $value.isLoading),
    totalItems: data.get(#totalItems, or: $value.totalItems),
    lowStockAlerts: data.get(#lowStockAlerts, or: $value.lowStockAlerts),
    totalValue: data.get(#totalValue, or: $value.totalValue),
    recentActivities: data.get(#recentActivities, or: $value.recentActivities),
    weeklyTrends: data.get(#weeklyTrends, or: $value.weeklyTrends),
  );

  @override
  DashboardStateCopyWith<$R2, DashboardState, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _DashboardStateCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

