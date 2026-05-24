import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/firebase/firebase_auth_service.dart';
import '../../domain/repositories/user_repository.dart';
import '../../features/calculator/presentation/pages/calculator_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/signin/presentation/pages/sign_in_page.dart';
import '../../features/borrower_details/presentation/pages/borrower_detail_page.dart';
import '../../features/borrower_details/presentation/pages/personal_detail_page.dart';
import '../../core/constants/shared_pref.dart';
import '../../core/utils/logger.dart';
import '../../core/utils/resources/data_state.dart';
import '../../locator.dart';
import 'app_routes.dart';
import 'guards/auth_guard.dart';

late final GoRouter router;

Future<String> _getInitialLocation() async {
  final prefs = locator<SharedPreferences>();
  final firebaseAuth = locator<FirebaseAuthService>();

  if (firebaseAuth.isSignedIn()) {
    try {
      final freshToken = await firebaseAuth.currentUser!.getIdToken(true);
      if (freshToken != null) {
        await prefs.setString(accessToken, freshToken);
      }
    } catch (e) {
      AppLogger.error('Failed to refresh Firebase token: $e');
    }
  }

  final token = prefs.getString(accessToken) ?? '';
  if (token.isEmpty) {
    final seenOnboarding = prefs.getBool(hasSeenOnboarding) ?? false;
    return seenOnboarding ? AppRoutes.auth : AppRoutes.onboarding;
  }

  try {
    final userRepository = locator<UserRepository>();
    final response = await userRepository.getMe();
    if (response is DataSuccess && response.data != null) {
      return AppRoutes.home;
    }
  } catch (e) {
    AppLogger.error('getMe failed during routing: $e');
  }

  return AppRoutes.auth;
}

Future<void> initRouter() async {
  // final initialLocation = await _getInitialLocation();

  router = GoRouter(
    initialLocation: AppRoutes.home,
    // redirect: (context, state) {
    //   final path = state.matchedLocation;
    //   final isAuth = AuthGuard.isAuthenticated();

    //   if (!isAuth) {
    //     if (path == AppRoutes.auth || path == AppRoutes.onboarding) return null;
    //     return AppRoutes.auth;
    //   }
    //   return null;
    // },
    routes: [
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: AppRoutes.auth,
        builder: (context, state) => const SignInPage(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: AppRoutes.calculator,
        builder: (context, state) => const CalculatorPage(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsPage(),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => const ProfilePage(),
      ),
      GoRoute(
        path: AppRoutes.borrowerDetails,
        builder: (context, state) => const BorrowerDetailPage(),
      ),
      GoRoute(
        path: AppRoutes.personalDetail,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return PersonalDetailPage(
            isGot: extra['isGot'] as bool,
            personName: extra['personName'] as String,
            interestRate: extra['interestRate'] as String,
            amount: extra['amount'] as String,
            interestAddedText: extra['interestAddedText'] as String,
            date: extra['date'] as String,
            principalAmount: extra['principalAmount'] as String,
            interestAmount: extra['interestAmount'] as String,
          );
        },
      ),
    ],
  );
}
