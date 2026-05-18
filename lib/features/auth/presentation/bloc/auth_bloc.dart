import 'package:bloc/bloc.dart';
import 'package:inter_test/features/auth/domain/repo/auth_repo.dart';
import 'package:inter_test/features/auth/domain/usecases/google_singin_usecases.dart';
import 'package:inter_test/features/auth/domain/usecases/phone_login_usecases.dart';
import 'package:inter_test/features/auth/domain/usecases/sing_up_usecases.dart';
import 'package:inter_test/features/auth/domain/usecases/verify_phonenum_usecases.dart';
import 'package:inter_test/features/auth/presentation/bloc/auth_event.dart';
import 'package:inter_test/features/auth/presentation/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final PhoneLoginUsecases phoneLoginUsecases;
  final AuthRepo authRepo;
  final VerifyPhonenumUsecases verifyPhonenumUsecases;
  final GoogleSinginUsecases googleSinginUsecases;
  final SingUpUsecases singUpUsecases;

  AuthBloc({
    required this.phoneLoginUsecases,
    required this.authRepo,
    required this.verifyPhonenumUsecases,
    required this.googleSinginUsecases,
    required this.singUpUsecases,
  }) : super(AuthInitial()) {
    on<AuthPhoneLogin>(_phoneLogin);
    on<AuthOTP>(_otpLogin);
    on<AuthGoogleSignIn>(_googleSignIn);
    on<AuthSignup>(_singUp);
  }

  Future<void> _phoneLogin(
    AuthPhoneLogin event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    try {
      await phoneLoginUsecases.phoneLogin(phoneNum: event.phoneNum);

      emit(AuthSuccess());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _singUp(AuthSignup event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    try {
      await phoneLoginUsecases.phoneLogin(phoneNum: event.phoneNum);

      emit(AuthSuccess());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _otpLogin(AuthOTP event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    try {
      await verifyPhonenumUsecases.verifyPhonenum(
        phoneNum: event.phoneNum,
        otp: event.otp,
      );

      emit(AuthSuccess());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _googleSignIn(
    AuthGoogleSignIn event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    try {
      await googleSinginUsecases.googleSignin(emailLInk: event.emailLink);

      emit(AuthSuccess());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}
