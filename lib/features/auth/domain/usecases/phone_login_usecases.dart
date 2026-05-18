import 'package:inter_test/features/auth/domain/repo/auth_repo.dart';

class PhoneLoginUsecases {
  final AuthRepo authRepo;

  const PhoneLoginUsecases(this.authRepo);

  Future<void> phoneLogin({required String phoneNum}) {
    return authRepo.sendOTP(phoneNum: phoneNum);
  }
}
