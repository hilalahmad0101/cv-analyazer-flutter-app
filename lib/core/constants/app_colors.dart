import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF1337EC);
  static const Color backgroundLight = Color(0xFFF6F6F8);
  static const Color backgroundDark = Color(0xFF101322);

  static const Color slate900 = Color(0xFF0F172A);
  static const Color slate600 = Color(0xFF475569);
  static const Color slate500 = Color(0xFF64748B);
  static const Color slate400 = Color(0xFF94A3B8);
  static const Color slate100 = Color(0xFFF1F5F9);
  static const Color slate200 = Color(0xFFE2E8F0);
  static const Color slate700 = Color(0xFF334155);
  static const Color slate800 = Color(0xFF1E293B);

  static const Color purple600 = Color(0xFF9333EA);
  static const Color purple100 = Color(0xFFF3E8FF);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, purple600],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
