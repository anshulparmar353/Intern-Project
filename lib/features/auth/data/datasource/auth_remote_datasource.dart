import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

class AuthRemoteDatasource {
  final FirebaseAuth firebaseAuth;

  final FirebaseStorage firebaseStorage;

  const AuthRemoteDatasource(this.firebaseAuth, this.firebaseStorage);

  Future<void> sendOtp({required String phoneNum}) async {
    await firebaseAuth.signInWithPhoneNumber(phoneNum);
  }

  Future<void> googleSignIn({required String email}) async {
    firebaseAuth.isSignInWithEmailLink(email);
  }

  Future<void> signup({
    required String email,
    required String password,
    required String phoneNum,
  }) async {
    firebaseAuth.isSignInWithEmailLink(email);
  }

  Future<void> verifyphoneNum({
    required String phoneNum,
    required String otp,
  }) async {
    firebaseAuth.verifyPhoneNumber(
      verificationCompleted: verificationCompleted,
      verificationFailed: verificationFailed,
      codeSent: codeSent,
      codeAutoRetrievalTimeout: codeAutoRetrievalTimeout,
    );
  }
}
