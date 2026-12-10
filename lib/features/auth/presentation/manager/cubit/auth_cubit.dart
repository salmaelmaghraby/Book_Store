import 'package:final_project/features/auth/domain/use_case/log_in_use_case.dart';
import 'package:final_project/features/auth/domain/use_case/sign_up_use_case.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../../../../../core/cubit/result.dart';

part 'auth_state.dart';
class AuthCubit extends Cubit<AuthState>{
  AuthCubit({
    required SignUpUseCase signUpUseCase,
    required LogInUseCase logInUseCase,
  })  : _signUpUseCase = signUpUseCase,
        _logInUseCase = logInUseCase,
        super(AuthInitial());
  final SignUpUseCase _signUpUseCase;
  final LogInUseCase _logInUseCase;
  Future<void> signUpFromCubit({
    required String username,
    required String email,
    required String password,
    required String address} ) async {
    emit(AuthLoading(action: AuthAction.signUp));
    final result = await  _signUpUseCase.call(userName: username, email: email, password: password, address: address);
    if(result is Success<void>){
      emit(AuthSuccess(action: AuthAction.signUp));
    }
    if(result is Failure<void>){
      emit(AuthFailure(errMassage: result.errMassage, action: AuthAction.signUp));
    }
  }

  Future<void> logInFromCubit({
    required String email,
    required String password,
  } ) async {
    emit(AuthLoading(action: AuthAction.login));
    final result = await  _logInUseCase.call(email: email, password: password);
    if(result is Success<void>){
      emit(AuthSuccess(action: AuthAction.login));
    }
    if(result is Failure<void>){
      emit(AuthFailure(errMassage: result.errMassage, action: AuthAction.login));
    }
  }
}