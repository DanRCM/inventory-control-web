abstract class AuthEvent {
  const AuthEvent();
}

class ChangeActiveUser extends AuthEvent {
  final String userName;
  const ChangeActiveUser(this.userName);
}
