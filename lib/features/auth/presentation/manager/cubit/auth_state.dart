part of 'auth_cubit.dart';

enum AuthAction { login, signUp }

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {
  final AuthAction action;

  AuthLoading({required this.action});
}

final class AuthSuccess extends AuthState {
  final AuthAction action;

  AuthSuccess({required this.action});
}

final class AuthFailure extends AuthState {
  final String errMassage;
  final AuthAction action;

  AuthFailure({
    required this.errMassage,
    required this.action,
  });
}