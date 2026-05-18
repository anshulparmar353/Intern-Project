abstract class AuthEvent {}

class AuthPhoneLogin extends AuthEvent {
  final String phoneNum;

  AuthPhoneLogin({required this.phoneNum});
}

class AuthOTP extends AuthEvent {
  final String phoneNum;
  final String otp;

  AuthOTP({required this.phoneNum, required this.otp});
}

class AuthGoogleSignIn extends AuthEvent {
  final String emailLink;

  AuthGoogleSignIn({required this.emailLink});
}

class AuthSignup extends AuthEvent {
  final String email;
  final String password;
  final String phoneNum;

  AuthSignup({
    required this.email,
    required this.password,
    required this.phoneNum,
  });
}
