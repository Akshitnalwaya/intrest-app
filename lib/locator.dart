import 'package:awesome_dio_interceptor/awesome_dio_interceptor.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
// import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'config/environment_config.dart';
import 'core/constants/api/api_constants.dart';
import 'core/constants/shared_pref.dart';
// import 'core/firebase/firebase_auth_service.dart';
import 'core/network/dio_client.dart';
import 'core/network/interceptors/auth_interceptor.dart';
import 'core/network/interceptors/error_interceptor.dart';
import 'core/network/network_info.dart';
// import 'data/datasource/remote/google_signin_service.dart';
import 'data/datasource/remote/user_service.dart';
// import 'data/repositories/google_signin_repository_imp.dart';
import 'data/repositories/user_repository_imp.dart';
// import 'domain/repositories/google_signin_repository.dart';
import 'domain/repositories/user_repository.dart';

final locator = GetIt.instance;

Future<void> initializeDependencies() async {
  // 1. SharedPreferences
  final sharedPreferences = await SharedPreferences.getInstance();
  locator.registerSingleton<SharedPreferences>(sharedPreferences);

  // 2. Dio with interceptors
  final dio = Dio();
  dio.options = BaseOptions(
    baseUrl: EnvironmentConfig.apiBaseUrl,
    connectTimeout: ApiConstants.connectionTimeout,
    receiveTimeout: ApiConstants.receiveTimeout,
    sendTimeout: ApiConstants.sendTimeout,
    headers: {
      'Connection': 'keep-alive',
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    },
  );
  dio.interceptors.add(AuthInterceptor(sharedPreferences));
  dio.interceptors.add(ErrorInterceptor());
  dio.interceptors.add(AwesomeDioInterceptor());
  locator.registerSingleton<Dio>(dio);

  // 3. Firebase & Google Sign-In
  // TODO: Re-enable when Firebase is active
  // locator.registerSingleton<FirebaseAuth>(FirebaseAuth.instance);
  // locator.registerSingleton<GoogleSignIn>(GoogleSignIn.instance);

  // 4. Network utilities
  locator.registerSingleton<Connectivity>(Connectivity());
  locator.registerSingleton<DioClient>(DioClient(sharedPreferences));
  locator.registerSingleton<NetworkInfo>(
    NetworkInfoImpl(locator<Connectivity>()),
  );

  // 5. Firebase Auth Service
  // TODO: Re-enable when Firebase is active
  // locator.registerSingleton<FirebaseAuthService>(
  //   FirebaseAuthService(locator<FirebaseAuth>(), locator<GoogleSignIn>()),
  // );

  // 6. Retrofit Services
  locator.registerSingleton<UserService>(UserService(locator<Dio>()));
  // locator.registerSingleton<GoogleSigninService>(
  //   GoogleSigninService(locator<Dio>()),
  // );

  // 7. Repositories
  locator.registerSingleton<UserRepository>(
    UserRepositoryImp(userService: locator<UserService>()),
  );
  // locator.registerSingleton<GoogleSigninRepository>(
  //   GoogleSigninRepositoryImp(
  //     googleSigninService: locator<GoogleSigninService>(),
  //   ),
  // );

  // 8. Set default access token if key does not exist
  if (!sharedPreferences.containsKey(accessToken)) {
    await sharedPreferences.setString(accessToken, '');
  }
}
