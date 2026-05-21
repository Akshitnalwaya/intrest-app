import 'package:shared_preferences/shared_preferences.dart';

import '../../../locator.dart';
import '../../constants/shared_pref.dart';

class AuthGuard {
  AuthGuard._();

  static bool isAuthenticated() {
    final prefs = locator<SharedPreferences>();
    final token = prefs.getString(accessToken) ?? '';
    return token.isNotEmpty;
  }
}
