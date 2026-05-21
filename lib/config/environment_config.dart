import '../core/constants/api/api_constants.dart';
import '../core/utils/logger.dart';

class EnvironmentConfig {
  EnvironmentConfig._();

  static const String environment = String.fromEnvironment(
    'ENVIRONMENT',
    defaultValue: 'development',
  );

  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: ApiConstants.baseUrlDev,
  );

  static const bool enableAnalytics = bool.fromEnvironment(
    'ENABLE_ANALYTICS',
    defaultValue: true,
  );

  static const bool enableCrashlytics = bool.fromEnvironment(
    'ENABLE_CRASHLYTICS',
    defaultValue: true,
  );

  static const bool enableLogging = bool.fromEnvironment(
    'ENABLE_LOGGING',
    defaultValue: true,
  );

  static bool get isDevelopment => environment == 'development';
  static bool get isStaging => environment == 'staging';
  static bool get isProduction => environment == 'production';

  static String get logLevel {
    if (isProduction) return 'error';
    if (isStaging) return 'warning';
    return 'debug';
  }

  static void printConfig() {
    if (!enableLogging) return;
    AppLogger.debug('========== Environment Configuration ==========');
    AppLogger.debug('Environment: $environment');
    AppLogger.debug('API Base URL: $apiBaseUrl');
    AppLogger.debug('Enable Logging: $enableLogging');
    AppLogger.debug('Log Level: $logLevel');
    AppLogger.debug('==============================================');
  }
}
