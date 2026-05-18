import 'package:inter_test/features/auth/domain/repo/auth_repo.dart';

class SingUpUsecases {
  final AuthRepo authRepo;

  SingUpUsecases(this.authRepo);

  Future<void> signUp({
    required String email,
    required String password,
    required String phoneNum,
  }) {
    return authRepo.signup(
      phoneNum: phoneNum,
      email: email,
      password: phoneNum,
    );
  }
}
