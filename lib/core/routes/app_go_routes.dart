import 'package:go_router/go_router.dart';
import 'package:inter_test/features/auth/presentation/view/login_page.dart';
import 'package:inter_test/features/auth/presentation/view/otp_page.dart';
import 'package:inter_test/features/auth/presentation/view/signup_page.dart';
import 'package:inter_test/features/onBoarding/presentation/view/onboarding_page.dart';
import 'package:inter_test/features/onBoarding/presentation/view/splash_screen.dart';

part 'app_routes.dart';

class AppGoRoutes {
  static GoRouter createRoute = GoRouter(
    initialLocation: AppRoutes.splashScreen,

    routes: [
      GoRoute(
        path: AppRoutes.splashScreen,
        builder: (context, state) => SplashScreen(),
      ),

      GoRoute(
        path: AppRoutes.loginScreen,
        builder: (context, state) => LoginPage(),
      ),

      GoRoute(
        path: AppRoutes.otpScreen,
        builder: (context, state) => OtpPage(),
      ),

      GoRoute(
        path: AppRoutes.singupScreen,
        builder: (context, state) => SignupPage(),
      ),

      GoRoute(
        path: AppRoutes.onboardingScreen,
        builder: (context, state) => OnboardingPage(),
      ),
    ],
  );
}
