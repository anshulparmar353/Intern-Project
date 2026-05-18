import 'package:inter_test/features/auth/domain/repo/auth_repo.dart';

class VerifyPhonenumUsecases {
  final AuthRepo authRepo;

  const VerifyPhonenumUsecases(this.authRepo);

  Future<void> verifyPhonenum({required String phoneNum, required String otp}) {
    return authRepo.verifyOTP(phoneNum: phoneNum, otp: otp);
  }
}
