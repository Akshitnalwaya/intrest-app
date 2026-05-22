import 'package:flutter/material.dart';

/// Utility / semantic colors used across the app.
class AppColors {
  AppColors._();

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Colors.transparent;

  /// Dividers, borders
  static const Color divider = Color(0xFF3F3F46);

  /// App background
  static const Color background = Color(0xFFF2F2F7);

  /// Semantic — error / success / warning / orange
  static const Color error = Color(0xFFEF4444);
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color orange = Color(0xFFF97316);
}

/// Text color scale — use for all text, icon, and foreground elements.
///
/// 50  → lightest (near-white, disabled / placeholder)
/// 900 → darkest  (near-black, primary text)
class PrimaryText {
  PrimaryText._();

  static const Color s50 = Color(0xFFE7E8EA);   // placeholder / disabled
  static const Color s100 = Color(0xFFB5B7BD);  // hint text
  static const Color s200 = Color(0xFF91949D);  // secondary text
  static const Color s300 = Color(0xFF5E6470);  // tertiary text
  static const Color s400 = Color(0xFF3F4555);  // body text (dark bg)
  static const Color s500 = Color(0xFF0F172A);  // primary text
  static const Color s600 = Color(0xFF0E1526);
  static const Color s700 = Color(0xFF0B101E);
  static const Color s800 = Color(0xFF080D17);
  static const Color s900 = Color(0xFF060A12);  // deepest / headings
}

/// Brand color scale — purple/indigo brand identity.
///
/// 50  → lightest tint (backgrounds, chips, badges)
/// 900 → darkest shade (hover states, pressed)
class PrimaryBrand {
  PrimaryBrand._();

  static const Color s50 = Color(0xFFEDEDFC);   // subtle tint bg
  static const Color s100 = Color(0xFFC8C6F7);  // light chip bg
  static const Color s200 = Color(0xFFAEAAF3);  // light accent
  static const Color s300 = Color(0xFF8983EE);
  static const Color s400 = Color(0xFF726BEA);
  static const Color s500 = Color(0xFF4F46E5);  // ← primary brand
  static const Color s600 = Color(0xFF4840D0);  // hover
  static const Color s700 = Color(0xFF3832A3);  // pressed
  static const Color s800 = Color(0xFF2B277E);
  static const Color s900 = Color(0xFF211D60);  // deepest shade
}
