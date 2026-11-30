abstract class UserAuthEvent {}

class EmailChanged extends UserAuthEvent {
  final String email;
  EmailChanged(this.email);
}

class PasswordChanged extends UserAuthEvent {
  final String password;
  PasswordChanged(this.password);
}

class NameChanged extends UserAuthEvent {
  final String name;
  NameChanged(this.name);
}

class UserLoginEvent extends UserAuthEvent {}

class UserSignupEvent extends UserAuthEvent {}

class UserGoogleSignInEvent extends UserAuthEvent{}