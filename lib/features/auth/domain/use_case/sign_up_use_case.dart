import 'package:final_project/core/cubit/result.dart';
import 'package:final_project/features/auth/domain/entities/user_entity.dart';
import 'package:final_project/features/auth/domain/repo/auth_repo.dart';

class SignUpUseCase {
  final AuthRepo _authRepo;
  SignUpUseCase({required this._authRepo});
  Future<Result<void>> call({
    required String userName,
    required String email,
    required String password,
    required String address,

})async{
    return await _authRepo.signUp(UserEntity(email: email, password: password , username: userName , address: address));
  }


}