import 'package:final_project/core/cubit/result.dart';
import 'package:final_project/features/auth/data/data_source/remote_data_source/auth_remote_data_source.dart';
import 'package:final_project/features/auth/domain/entities/user_entity.dart';
import 'package:final_project/features/auth/domain/repo/auth_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepoImpl implements AuthRepo{
  final AuthRemoteDataSource _remoteDataSource;
  AuthRepoImpl({required this._remoteDataSource});
  @override
  Future<Result<void>> logIn(UserEntity userEntity)async {
    try{
    await _remoteDataSource.logIn(email: userEntity.email, password: userEntity.password);
    return Success(data: null);
    }on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return Failure(errMassage: "user not found");
      } else if (e.code == 'wrong-password') {
        return Failure(errMassage: 'Wrong password provided for that user.');
      } else {
        return Failure(errMassage: e.toString());
      }
    }
  }

  @override
  Future<Result<void>> signUp(UserEntity userEntity)async {
    try{
      await _remoteDataSource.signUp(username: userEntity.username!, email: userEntity.email, password: userEntity.password, address: userEntity.address!);
      return Success(data: null);
    }on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return Failure(errMassage: "the password provided is too weak.");
      } else if (e.code == 'email-already-in-use') {
        return Failure(errMassage: "the account already exists for that email");
      }else if(userEntity.username == null || userEntity.address == null){
        return Failure(errMassage: 'Username and address are required for sign up.');
      } else {
        return Failure(errMassage: e.toString());
      }
    }
  }
  
}