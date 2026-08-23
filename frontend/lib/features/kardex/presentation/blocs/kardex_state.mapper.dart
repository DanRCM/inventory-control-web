// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'kardex_state.dart';

class KardexStateMapper extends ClassMapperBase<KardexState> {
  KardexStateMapper._();

  static KardexStateMapper? _instance;
  static KardexStateMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = KardexStateMapper._());
      KardexEntryMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'KardexState';

  static bool _$isLoading(KardexState v) => v.isLoading;
  static const Field<KardexState, bool> _f$isLoading = Field(
    'isLoading',
    _$isLoading,
    opt: true,
    def: false,
  );
  static List<KardexEntry> _$entries(KardexState v) => v.entries;
  static const Field<KardexState, List<KardexEntry>> _f$entries = Field(
    'entries',
    _$entries,
    opt: true,
    def: const [],
  );
  static List<KardexEntry> _$filteredEntries(KardexState v) =>
      v.filteredEntries;
  static const Field<KardexState, List<KardexEntry>> _f$filteredEntries = Field(
    'filteredEntries',
    _$filteredEntries,
    opt: true,
    def: const [],
  );
  static int? _$selectedProductId(KardexState v) => v.selectedProductId;
  static const Field<KardexState, int> _f$selectedProductId = Field(
    'selectedProductId',
    _$selectedProductId,
    opt: true,
  );
  static String _$selectedType(KardexState v) => v.selectedType;
  static const Field<KardexState, String> _f$selectedType = Field(
    'selectedType',
    _$selectedType,
    opt: true,
    def: 'all',
  );

  @override
  final MappableFields<KardexState> fields = const {
    #isLoading: _f$isLoading,
    #entries: _f$entries,
    #filteredEntries: _f$filteredEntries,
    #selectedProductId: _f$selectedProductId,
    #selectedType: _f$selectedType,
  };

  static KardexState _instantiate(DecodingData data) {
    return KardexState(
      isLoading: data.dec(_f$isLoading),
      entries: data.dec(_f$entries),
      filteredEntries: data.dec(_f$filteredEntries),
      selectedProductId: data.dec(_f$selectedProductId),
      selectedType: data.dec(_f$selectedType),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static KardexState fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<KardexState>(map);
  }

  static KardexState fromJson(String json) {
    return ensureInitialized().decodeJson<KardexState>(json);
  }
}

mixin KardexStateMappable {
  String toJson() {
    return KardexStateMapper.ensureInitialized().encodeJson<KardexState>(
      this as KardexState,
    );
  }

  Map<String, dynamic> toMap() {
    return KardexStateMapper.ensureInitialized().encodeMap<KardexState>(
      this as KardexState,
    );
  }

  KardexStateCopyWith<KardexState, KardexState, KardexState> get copyWith =>
      _KardexStateCopyWithImpl<KardexState, KardexState>(
        this as KardexState,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return KardexStateMapper.ensureInitialized().stringifyValue(
      this as KardexState,
    );
  }

  @override
  bool operator ==(Object other) {
    return KardexStateMapper.ensureInitialized().equalsValue(
      this as KardexState,
      other,
    );
  }

  @override
  int get hashCode {
    return KardexStateMapper.ensureInitialized().hashValue(this as KardexState);
  }
}

extension KardexStateValueCopy<$R, $Out>
    on ObjectCopyWith<$R, KardexState, $Out> {
  KardexStateCopyWith<$R, KardexState, $Out> get $asKardexState =>
      $base.as((v, t, t2) => _KardexStateCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class KardexStateCopyWith<$R, $In extends KardexState, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<
    $R,
    KardexEntry,
    KardexEntryCopyWith<$R, KardexEntry, KardexEntry>
  >
  get entries;
  ListCopyWith<
    $R,
    KardexEntry,
    KardexEntryCopyWith<$R, KardexEntry, KardexEntry>
  >
  get filteredEntries;
  $R call({
    bool? isLoading,
    List<KardexEntry>? entries,
    List<KardexEntry>? filteredEntries,
    int? selectedProductId,
    String? selectedType,
  });
  KardexStateCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _KardexStateCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, KardexState, $Out>
    implements KardexStateCopyWith<$R, KardexState, $Out> {
  _KardexStateCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<KardexState> $mapper =
      KardexStateMapper.ensureInitialized();
  @override
  ListCopyWith<
    $R,
    KardexEntry,
    KardexEntryCopyWith<$R, KardexEntry, KardexEntry>
  >
  get entries => ListCopyWith(
    $value.entries,
    (v, t) => v.copyWith.$chain(t),
    (v) => call(entries: v),
  );
  @override
  ListCopyWith<
    $R,
    KardexEntry,
    KardexEntryCopyWith<$R, KardexEntry, KardexEntry>
  >
  get filteredEntries => ListCopyWith(
    $value.filteredEntries,
    (v, t) => v.copyWith.$chain(t),
    (v) => call(filteredEntries: v),
  );
  @override
  $R call({
    bool? isLoading,
    List<KardexEntry>? entries,
    List<KardexEntry>? filteredEntries,
    Object? selectedProductId = $none,
    String? selectedType,
  }) => $apply(
    FieldCopyWithData({
      if (isLoading != null) #isLoading: isLoading,
      if (entries != null) #entries: entries,
      if (filteredEntries != null) #filteredEntries: filteredEntries,
      if (selectedProductId != $none) #selectedProductId: selectedProductId,
      if (selectedType != null) #selectedType: selectedType,
    }),
  );
  @override
  KardexState $make(CopyWithData data) => KardexState(
    isLoading: data.get(#isLoading, or: $value.isLoading),
    entries: data.get(#entries, or: $value.entries),
    filteredEntries: data.get(#filteredEntries, or: $value.filteredEntries),
    selectedProductId: data.get(
      #selectedProductId,
      or: $value.selectedProductId,
    ),
    selectedType: data.get(#selectedType, or: $value.selectedType),
  );

  @override
  KardexStateCopyWith<$R2, KardexState, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _KardexStateCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

