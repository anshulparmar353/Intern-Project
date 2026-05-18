abstract class AuthRepo {
  Future<void> sendOTP({required String phoneNum});

  Future<void> verifyOTP({required String phoneNum, required String otp});

  Future<void> signup({
    required String email,
    required String password,
    required String phoneNum,
  });

  Future<void> googleSignin({required String emailLink});
}
