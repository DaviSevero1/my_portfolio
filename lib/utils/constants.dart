import 'package:flutter/material.dart';

class AppConstants {
  // Breakpoints
  static const double mobileBreakpoint = 768;
  static const double tabletBreakpoint = 1024;
  static const double desktopBreakpoint = 1200;

  // Spacing
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0;
  static const double spacingXL = 32.0;
  static const double spacingXXL = 48.0;
  static const double spacingXXXL = 64.0;

  // Border radius
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 24.0;

  // Animation durations
  static const Duration animationDurationFast = Duration(milliseconds: 200);
  static const Duration animationDurationMedium = Duration(milliseconds: 300);
  static const Duration animationDurationSlow = Duration(milliseconds: 500);

  // Section heights
  static const double heroSectionHeight = 600.0;
  static const double sectionMinHeight = 400.0;

  // Colors
  static const Color primaryBlue = Color(0xFF2196F3);
  static const Color secondaryTeal = Color(0xFF03DAC6);
  static const Color accentOrange = Color(0xFFFF9800);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryBlue, secondaryTeal],
  );

  static const LinearGradient darkGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1E1E1E), Color(0xFF2D2D2D)],
  );
}

class AppStrings {
  static const String linkedInUrl =
      'https://linkedin.com/in/davi-severo-santana';
  static const String githubUrl = 'https://github.com/davisevero';
  static const String email = 'davi.severo@example.com';
}
