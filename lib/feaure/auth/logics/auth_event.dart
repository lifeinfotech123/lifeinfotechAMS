abstract class AuthEvent {}


class UserLoginEvent extends AuthEvent {
  final String email;
  final String password;
  UserLoginEvent(this.email, this.password);
}

class AdminLoginEvent extends AuthEvent {
  final String email;
  final String password;
  AdminLoginEvent(this.email, this.password);
}
