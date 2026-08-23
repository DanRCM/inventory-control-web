import 'package:dart_mappable/dart_mappable.dart';

part 'auth_state.mapper.dart';

@MappableClass()
class AuthState with AuthStateMappable {
  final String currentUser;
  final List<String> availableUsers;

  const AuthState({
    this.currentUser = 'Sofía Izaguirre',
    this.availableUsers = const [
      'Sofía Izaguirre',
      'Daniel Cortez',
      'Alexander Nieves',
    ],
  });
}
