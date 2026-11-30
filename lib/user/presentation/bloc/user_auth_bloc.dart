import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/user/domain/usecases/google_signin_usercase.dart';
import '../../domain/usecases/user_login.dart';
import '../../domain/usecases/user_signup.dart';
import 'user_auth_event.dart';
import 'user_auth_state.dart';

class UserAuthBloc extends Bloc<UserAuthEvent, UserAuthState> {
  final UserLogin loginUsecase;
  final UserSignup signupUsecase;
  final GoogleSignInUseCase googleSignInUsecase;

  UserAuthBloc({
    required this.loginUsecase,
    required this.signupUsecase,
    required this.googleSignInUsecase,
  }) : super(const UserAuthState()) {
    on<NameChanged>((e, emit) {
      emit(state.copyWith(name: e.name));
    });

    on<EmailChanged>((e, emit) {
      emit(state.copyWith(email: e.email));
    });

    on<PasswordChanged>((e, emit) {
      emit(state.copyWith(password: e.password));
    });

    on<UserSignupEvent>(_onSignup);
    on<UserLoginEvent>(_onLogin);

    on<UserGoogleSignInEvent>(_onGoogleSignIn);
  }

  // 🔐 SIGNUP
  Future<void> _onSignup(
    UserSignupEvent event,
    Emitter<UserAuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading, error: null));

    try {
      await signupUsecase(
        name: state.name,
        email: state.email,
        password: state.password,
      );

      emit(state.copyWith(status: AuthStatus.success));
    } catch (e) {
      final message = e.toString().contains('network')
          ? 'Check your internet connection'
          : e.toString();

      emit(state.copyWith(status: AuthStatus.failure, error: message));
    }
  }

  // 🔐 LOGIN
  Future<void> _onLogin(
    UserLoginEvent event,
    Emitter<UserAuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading, error: null));

    try {
      await loginUsecase(state.email, state.password);
      emit(state.copyWith(status: AuthStatus.success));
    } catch (e) {
      final message = e.toString().contains('network')
          ? 'Check your internet connection'
          : e.toString();

      emit(state.copyWith(status: AuthStatus.failure, error: message));
    }
  }

  Future<void> _onGoogleSignIn(
  UserGoogleSignInEvent event,
  Emitter<UserAuthState> emit,
) async {
  emit(state.copyWith(status: AuthStatus.loading, error: null));

  try {
    await googleSignInUsecase();
    emit(state.copyWith(status: AuthStatus.success));
  } catch (e) {
    emit(state.copyWith(
      status: AuthStatus.failure,
      error: e.toString(),
    ));
  }
}

}
