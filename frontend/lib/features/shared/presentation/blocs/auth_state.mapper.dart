// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'auth_state.dart';

class AuthStateMapper extends ClassMapperBase<AuthState> {
  AuthStateMapper._();

  static AuthStateMapper? _instance;
  static AuthStateMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = AuthStateMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'AuthState';

  static String _$currentUser(AuthState v) => v.currentUser;
  static const Field<AuthState, String> _f$currentUser = Field(
    'currentUser',
    _$currentUser,
    opt: true,
    def: 'Sofía Izaguirre',
  );
  static List<String> _$availableUsers(AuthState v) => v.availableUsers;
  static const Field<AuthState, List<String>> _f$availableUsers = Field(
    'availableUsers',
    _$availableUsers,
    opt: true,
    def: const ['Sofía Izaguirre', 'Daniel Cortez', 'Alexander Nieves'],
  );

  @override
  final MappableFields<AuthState> fields = const {
    #currentUser: _f$currentUser,
    #availableUsers: _f$availableUsers,
  };

  static AuthState _instantiate(DecodingData data) {
    return AuthState(
      currentUser: data.dec(_f$currentUser),
      availableUsers: data.dec(_f$availableUsers),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static AuthState fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<AuthState>(map);
  }

  static AuthState fromJson(String json) {
    return ensureInitialized().decodeJson<AuthState>(json);
  }
}

mixin AuthStateMappable {
  String toJson() {
    return AuthStateMapper.ensureInitialized().encodeJson<AuthState>(
      this as AuthState,
    );
  }

  Map<String, dynamic> toMap() {
    return AuthStateMapper.ensureInitialized().encodeMap<AuthState>(
      this as AuthState,
    );
  }

  AuthStateCopyWith<AuthState, AuthState, AuthState> get copyWith =>
      _AuthStateCopyWithImpl<AuthState, AuthState>(
        this as AuthState,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return AuthStateMapper.ensureInitialized().stringifyValue(
      this as AuthState,
    );
  }

  @override
  bool operator ==(Object other) {
    return AuthStateMapper.ensureInitialized().equalsValue(
      this as AuthState,
      other,
    );
  }

  @override
  int get hashCode {
    return AuthStateMapper.ensureInitialized().hashValue(this as AuthState);
  }
}

extension AuthStateValueCopy<$R, $Out> on ObjectCopyWith<$R, AuthState, $Out> {
  AuthStateCopyWith<$R, AuthState, $Out> get $asAuthState =>
      $base.as((v, t, t2) => _AuthStateCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class AuthStateCopyWith<$R, $In extends AuthState, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>>
  get availableUsers;
  $R call({String? currentUser, List<String>? availableUsers});
  AuthStateCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _AuthStateCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, AuthState, $Out>
    implements AuthStateCopyWith<$R, AuthState, $Out> {
  _AuthStateCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<AuthState> $mapper =
      AuthStateMapper.ensureInitialized();
  @override
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>>
  get availableUsers => ListCopyWith(
    $value.availableUsers,
    (v, t) => ObjectCopyWith(v, $identity, t),
    (v) => call(availableUsers: v),
  );
  @override
  $R call({String? currentUser, List<String>? availableUsers}) => $apply(
    FieldCopyWithData({
      if (currentUser != null) #currentUser: currentUser,
      if (availableUsers != null) #availableUsers: availableUsers,
    }),
  );
  @override
  AuthState $make(CopyWithData data) => AuthState(
    currentUser: data.get(#currentUser, or: $value.currentUser),
    availableUsers: data.get(#availableUsers, or: $value.availableUsers),
  );

  @override
  AuthStateCopyWith<$R2, AuthState, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _AuthStateCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

