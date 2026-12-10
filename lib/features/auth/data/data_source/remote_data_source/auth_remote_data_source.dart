abstract class AuthRemoteDataSource {
  Future<void> signUp({
    required String username ,
    required String email ,
    required String password ,
    required String address
  });

  Future<void> logIn({
    required String email ,
    required String password ,

  });

}