import 'package:inter_test/features/auth/domain/repo/auth_repo.dart';

class GoogleSinginUsecases {
  final AuthRepo authRepo;

  const GoogleSinginUsecases(this.authRepo);

  Future<void> googleSignin({required String emailLInk}) {
    return authRepo.googleSignin(emailLink: emailLInk);
  }
}
