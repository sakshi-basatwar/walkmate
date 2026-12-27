import 'package:flutter/material.dart';

class AppColor {
  // ── New semantic palette ──────────────────────────────────────────────────
  /// Deep navy – primary text and headings
  static const Color navy = Color(0xFF1A2B4A);

  /// Mint-green – primary action colour, accents, rings
  static const Color primary = Color(0xFF4CAF90);

  /// Soft mint tint – card highlights, pill backgrounds
  static const Color primaryLight = Color(0xFFE8F5F0);

  /// Coral – secondary accent, calorie / streak indicators
  static const Color accent = Color(0xFFFF6B6B);

  /// Soft coral tint
  static const Color accentLight = Color(0xFFFFEEEE);

  /// Pure white – card surfaces
  static const Color card = Color(0xFFFFFFFF);

  /// Off-white – page background
  static const Color background = Color(0xFFF4F7F5);

  /// Warm grey – muted text, dividers, unselected icons
  static const Color muted = Color(0xFF9BA8A0);

  /// Amber – XP / gold stars
  static const Color gold = Color(0xFFFFC107);

  /// Soft amber tint
  static const Color goldLight = Color(0xFFFFF8E1);

  /// Sky blue – water / hydration
  static const Color sky = Color(0xFF5BC4E0);

  // ── Legacy aliases – kept so existing screens compile unchanged ───────────
  static const Color second  = Colors.black;
  static const Color third   = Colors.white;
  static const Color fourt   = Colors.red;
  static const Color fifth   = Colors.blue;
  static const Color sixth   = Colors.yellow;
  static const Color eight   = Colors.grey;
  static const Color? night  = Color.fromARGB(255, 239, 159, 185);
  static const Color tenth   = Colors.green;
  static const Color eleven  = Colors.orange;
  static const Color tweleve = Colors.pinkAccent;
}
