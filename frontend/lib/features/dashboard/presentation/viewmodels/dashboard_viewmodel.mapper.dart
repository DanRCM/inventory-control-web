// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'dashboard_viewmodel.dart';

class DashboardViewModelMapper extends ClassMapperBase<DashboardViewModel> {
  DashboardViewModelMapper._();

  static DashboardViewModelMapper? _instance;
  static DashboardViewModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = DashboardViewModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'DashboardViewModel';

  static bool _$isLoading(DashboardViewModel v) => v.isLoading;
  static const Field<DashboardViewModel, bool> _f$isLoading = Field(
    'isLoading',
    _$isLoading,
    opt: true,
    def: false,
  );

  @override
  final MappableFields<DashboardViewModel> fields = const {
    #isLoading: _f$isLoading,
  };

  static DashboardViewModel _instantiate(DecodingData data) {
    return DashboardViewModel(isLoading: data.dec(_f$isLoading));
  }

  @override
  final Function instantiate = _instantiate;

  static DashboardViewModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<DashboardViewModel>(map);
  }

  static DashboardViewModel fromJson(String json) {
    return ensureInitialized().decodeJson<DashboardViewModel>(json);
  }
}

mixin DashboardViewModelMappable {
  String toJson() {
    return DashboardViewModelMapper.ensureInitialized()
        .encodeJson<DashboardViewModel>(this as DashboardViewModel);
  }

  Map<String, dynamic> toMap() {
    return DashboardViewModelMapper.ensureInitialized()
        .encodeMap<DashboardViewModel>(this as DashboardViewModel);
  }

  DashboardViewModelCopyWith<
    DashboardViewModel,
    DashboardViewModel,
    DashboardViewModel
  >
  get copyWith =>
      _DashboardViewModelCopyWithImpl<DashboardViewModel, DashboardViewModel>(
        this as DashboardViewModel,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return DashboardViewModelMapper.ensureInitialized().stringifyValue(
      this as DashboardViewModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return DashboardViewModelMapper.ensureInitialized().equalsValue(
      this as DashboardViewModel,
      other,
    );
  }

  @override
  int get hashCode {
    return DashboardViewModelMapper.ensureInitialized().hashValue(
      this as DashboardViewModel,
    );
  }
}

extension DashboardViewModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, DashboardViewModel, $Out> {
  DashboardViewModelCopyWith<$R, DashboardViewModel, $Out>
  get $asDashboardViewModel => $base.as(
    (v, t, t2) => _DashboardViewModelCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class DashboardViewModelCopyWith<
  $R,
  $In extends DashboardViewModel,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({bool? isLoading});
  DashboardViewModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _DashboardViewModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, DashboardViewModel, $Out>
    implements DashboardViewModelCopyWith<$R, DashboardViewModel, $Out> {
  _DashboardViewModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<DashboardViewModel> $mapper =
      DashboardViewModelMapper.ensureInitialized();
  @override
  $R call({bool? isLoading}) =>
      $apply(FieldCopyWithData({if (isLoading != null) #isLoading: isLoading}));
  @override
  DashboardViewModel $make(CopyWithData data) =>
      DashboardViewModel(isLoading: data.get(#isLoading, or: $value.isLoading));

  @override
  DashboardViewModelCopyWith<$R2, DashboardViewModel, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _DashboardViewModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

