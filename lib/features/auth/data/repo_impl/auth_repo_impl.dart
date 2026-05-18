import 'package:inter_test/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:inter_test/features/auth/domain/repo/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthRemoteDatasource authRemote;

  const AuthRepoImpl(this.authRemote, Object object);

  @override
  Future<void> sendOTP({required String phoneNum}) {
    return authRemote.sendOtp(phoneNum: phoneNum);
  }

  @override
  Future<void> verifyOTP({required String phoneNum, required String otp}) {
    return authRemote.verifyphoneNum(phoneNum: phoneNum, otp: otp);
  }

  @override
  Future<void> googleSignin({required String emailLink}) {
    return authRemote.googleSignIn(email: emailLink);
  }

  @override
  Future<void> signup({
    required String email,
    required String password,
    required String phoneNum,
  }) {
    return authRemote.signup(
      email: email,
      password: password,
      phoneNum: phoneNum,
    );
  }
}
