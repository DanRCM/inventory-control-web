// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'recent_activity_model.dart';

class RecentActivityModelMapper extends ClassMapperBase<RecentActivityModel> {
  RecentActivityModelMapper._();

  static RecentActivityModelMapper? _instance;
  static RecentActivityModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = RecentActivityModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'RecentActivityModel';

  static String _$productoNombre(RecentActivityModel v) => v.productoNombre;
  static const Field<RecentActivityModel, String> _f$productoNombre = Field(
    'productoNombre',
    _$productoNombre,
    key: r'producto_nombre',
  );
  static String _$tipoMovimiento(RecentActivityModel v) => v.tipoMovimiento;
  static const Field<RecentActivityModel, String> _f$tipoMovimiento = Field(
    'tipoMovimiento',
    _$tipoMovimiento,
    key: r'tipo_movimiento',
  );
  static int _$cantidad(RecentActivityModel v) => v.cantidad;
  static const Field<RecentActivityModel, int> _f$cantidad = Field(
    'cantidad',
    _$cantidad,
  );
  static String? _$responsable(RecentActivityModel v) => v.responsable;
  static const Field<RecentActivityModel, String> _f$responsable = Field(
    'responsable',
    _$responsable,
    opt: true,
  );
  static String _$fecha(RecentActivityModel v) => v.fecha;
  static const Field<RecentActivityModel, String> _f$fecha = Field(
    'fecha',
    _$fecha,
  );

  @override
  final MappableFields<RecentActivityModel> fields = const {
    #productoNombre: _f$productoNombre,
    #tipoMovimiento: _f$tipoMovimiento,
    #cantidad: _f$cantidad,
    #responsable: _f$responsable,
    #fecha: _f$fecha,
  };

  static RecentActivityModel _instantiate(DecodingData data) {
    return RecentActivityModel(
      productoNombre: data.dec(_f$productoNombre),
      tipoMovimiento: data.dec(_f$tipoMovimiento),
      cantidad: data.dec(_f$cantidad),
      responsable: data.dec(_f$responsable),
      fecha: data.dec(_f$fecha),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static RecentActivityModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<RecentActivityModel>(map);
  }

  static RecentActivityModel fromJson(String json) {
    return ensureInitialized().decodeJson<RecentActivityModel>(json);
  }
}

mixin RecentActivityModelMappable {
  String toJson() {
    return RecentActivityModelMapper.ensureInitialized()
        .encodeJson<RecentActivityModel>(this as RecentActivityModel);
  }

  Map<String, dynamic> toMap() {
    return RecentActivityModelMapper.ensureInitialized()
        .encodeMap<RecentActivityModel>(this as RecentActivityModel);
  }

  RecentActivityModelCopyWith<
    RecentActivityModel,
    RecentActivityModel,
    RecentActivityModel
  >
  get copyWith =>
      _RecentActivityModelCopyWithImpl<
        RecentActivityModel,
        RecentActivityModel
      >(this as RecentActivityModel, $identity, $identity);
  @override
  String toString() {
    return RecentActivityModelMapper.ensureInitialized().stringifyValue(
      this as RecentActivityModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return RecentActivityModelMapper.ensureInitialized().equalsValue(
      this as RecentActivityModel,
      other,
    );
  }

  @override
  int get hashCode {
    return RecentActivityModelMapper.ensureInitialized().hashValue(
      this as RecentActivityModel,
    );
  }
}

extension RecentActivityModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, RecentActivityModel, $Out> {
  RecentActivityModelCopyWith<$R, RecentActivityModel, $Out>
  get $asRecentActivityModel => $base.as(
    (v, t, t2) => _RecentActivityModelCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class RecentActivityModelCopyWith<
  $R,
  $In extends RecentActivityModel,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    String? productoNombre,
    String? tipoMovimiento,
    int? cantidad,
    String? responsable,
    String? fecha,
  });
  RecentActivityModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _RecentActivityModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, RecentActivityModel, $Out>
    implements RecentActivityModelCopyWith<$R, RecentActivityModel, $Out> {
  _RecentActivityModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<RecentActivityModel> $mapper =
      RecentActivityModelMapper.ensureInitialized();
  @override
  $R call({
    String? productoNombre,
    String? tipoMovimiento,
    int? cantidad,
    Object? responsable = $none,
    String? fecha,
  }) => $apply(
    FieldCopyWithData({
      if (productoNombre != null) #productoNombre: productoNombre,
      if (tipoMovimiento != null) #tipoMovimiento: tipoMovimiento,
      if (cantidad != null) #cantidad: cantidad,
      if (responsable != $none) #responsable: responsable,
      if (fecha != null) #fecha: fecha,
    }),
  );
  @override
  RecentActivityModel $make(CopyWithData data) => RecentActivityModel(
    productoNombre: data.get(#productoNombre, or: $value.productoNombre),
    tipoMovimiento: data.get(#tipoMovimiento, or: $value.tipoMovimiento),
    cantidad: data.get(#cantidad, or: $value.cantidad),
    responsable: data.get(#responsable, or: $value.responsable),
    fecha: data.get(#fecha, or: $value.fecha),
  );

  @override
  RecentActivityModelCopyWith<$R2, RecentActivityModel, $Out2>
  $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _RecentActivityModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

