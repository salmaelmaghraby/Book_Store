import 'package:final_project/features/auth/domain/entities/user_entity.dart';
import 'package:final_project/features/auth/domain/repo/auth_repo.dart';

import '../../../../core/cubit/result.dart';

class LogInUseCase {
  final AuthRepo _authRepo;

  LogInUseCase({required this._authRepo});
  Future<Result<void>> call({
    required String email,
    required String password,
})async{
    return await _authRepo.logIn(UserEntity(email: email, password: password));
  }


}