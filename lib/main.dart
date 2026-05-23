// import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_sign_in/google_sign_in.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toastification/toastification.dart';

import 'config/environment_config.dart';
import 'core/bloc/bloc_observer.dart';
// import 'core/firebase/firebase_auth_service.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/logger.dart';
// import 'domain/repositories/google_signin_repository.dart';
// import 'domain/repositories/user_repository.dart';
// import 'features/signin/presentation/bloc/auth_bloc.dart';
// import 'firebase_options.dart';
import 'locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  if (EnvironmentConfig.enableLogging) {
    EnvironmentConfig.printConfig();
  }

  // Initialize HydratedBloc storage
  AppLogger.debug('Step 1: HydratedBloc storage...');
  final appDir = await getApplicationDocumentsDirectory();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory(appDir.path),
  );
  AppLogger.debug('Step 1: done');

  // Firebase must be initialized BEFORE DI
  // TODO: Re-enable Firebase when GoogleService-Info.plist is configured
  // try {
  //   AppLogger.debug('Step 2: Firebase init (apps: ${Firebase.apps.length})...');
  //   if (Firebase.apps.isEmpty) {
  //     await Firebase.initializeApp(
  //       options: DefaultFirebaseOptions.currentPlatform,
  //     );
  //   }
  //   AppLogger.debug('Step 2: done');
  //   AppLogger.debug('Step 3: initializeDependencies...');
  //   await initializeDependencies();
  //   AppLogger.info('Critical services (Firebase & DI) initialized');
  // } catch (e) {
  //   AppLogger.error('Initialization error: $e');
  //   rethrow;
  // }
  AppLogger.debug('Step 2: Firebase skipped (UI-only mode)');
  await initializeDependencies();
  AppLogger.info('DI initialized');

  // Set global BLoC observer for debugging
  Bloc.observer = AppBlocObserver();

  // Initialize Google Sign-In
  // TODO: Re-enable when Firebase is active
  // try {
  //   await GoogleSignIn.instance.initialize();
  // } catch (e) {
  //   AppLogger.error('Google Sign-In initialization error: $e');
  // }

  // Initialize router (checks auth status for initial route)
  await initRouter();
  AppLogger.info('App initialized successfully');

  runApp(const ProviderScope(child: MoneyInterestApp()));
}

class MoneyInterestApp extends StatelessWidget {
  const MoneyInterestApp({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: Re-enable MultiBlocProvider when Firebase is active
    // return MultiBlocProvider(
    //   providers: [
    //     BlocProvider(
    //       create: (_) => AuthBloc(
    //         locator<FirebaseAuthService>(),
    //         locator<GoogleSigninRepository>(),
    //         locator<UserRepository>(),
    //         locator<SharedPreferences>(),
    //       ),
    //     ),
    //   ],
    //   child: ...
    // );
    return ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return ToastificationWrapper(
            child: MaterialApp.router(
              routerConfig: router,
              title: 'Money Interest',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.darkTheme,
            ),
          );
        },
      );
  }
}
