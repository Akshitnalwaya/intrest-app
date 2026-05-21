import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../constants/api/api_constants.dart';
import '../../constants/shared_pref.dart';
import '../../utils/logger.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._prefs);
  final SharedPreferences _prefs;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.path.contains(ApiConstants.googleSignIn)) {
      AppLogger.debug('AuthInterceptor: Skipping headers for auth endpoint');
      return super.onRequest(options, handler);
    }

    final token = _prefs.getString(accessToken);
    AppLogger.debug(
      'AuthInterceptor: Request to ${options.uri} - Token: ${token != null ? "FOUND" : "MISSING"}',
    );

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    } else {
      AppLogger.warning('AuthInterceptor: Access token not found in storage!');
    }

    super.onRequest(options, handler);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      await _clearTokens();
    }
    super.onError(err, handler);
  }

  Future<void> _clearTokens() async {
    await _prefs.remove(accessToken);
    await _prefs.remove(refreshToken);
  }
}
