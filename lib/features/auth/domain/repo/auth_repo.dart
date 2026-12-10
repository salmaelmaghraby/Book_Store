import 'package:final_project/core/cubit/result.dart';
import 'package:final_project/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepo {
Future<Result<void>> signUp(UserEntity userEntity);
Future<Result<void>> logIn(UserEntity userEntity);
}