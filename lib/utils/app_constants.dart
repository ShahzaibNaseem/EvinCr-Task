import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  AppColors._();

  static const Color background          = Color(0xFF0F131F);
  static const Color surface             = Color(0xFF0F131F);
  static const Color surfaceDim          = Color(0xFF0F131F);
  static const Color surfaceContainerLowest = Color(0xFF0A0E1A);
  static const Color surfaceContainerLow = Color(0xFF171B28);
  static const Color surfaceContainer    = Color(0xFF1B1F2C);
  static const Color surfaceContainerHigh= Color(0xFF262A37);
  static const Color surfaceContainerHighest = Color(0xFF313442);
  static const Color surfaceBright       = Color(0xFF353946);
  static const Color surfaceVariant      = Color(0xFF313442);

  static const Color primary             = Color(0xFFB0C6FF);
  static const Color onPrimary           = Color(0xFF002C6F);
  static const Color primaryContainer    = Color(0xFF578CFF);
  static const Color onPrimaryContainer  = Color(0xFF002662);
  static const Color primaryFixed        = Color(0xFFD9E2FF);
  static const Color primaryFixedDim     = Color(0xFFB0C6FF);
  static const Color inversePrimary      = Color(0xFF0057CC);

  static const Color secondary           = Color(0xFFFFB68D);
  static const Color onSecondary         = Color(0xFF532200);
  static const Color secondaryContainer  = Color(0xFFB95502);
  static const Color onSecondaryContainer= Color(0xFFFFF7F4);
  static const Color secondaryFixed      = Color(0xFFFFDBC9);
  static const Color secondaryFixedDim   = Color(0xFFFFB68D);

  static const Color tertiary            = Color(0xFFD0BCFF);
  static const Color onTertiary          = Color(0xFF3C0091);
  static const Color tertiaryContainer   = Color(0xFFA078FF);
  static const Color onTertiaryContainer = Color(0xFF340080);
  static const Color tertiaryFixed       = Color(0xFFE9DDFF);
  static const Color tertiaryFixedDim    = Color(0xFFD0BCFF);

  static const Color onBackground        = Color(0xFFDFE2F3);
  static const Color onSurface           = Color(0xFFDFE2F3);
  static const Color onSurfaceVariant    = Color(0xFFC2C6D7);
  static const Color inverseSurface      = Color(0xFFDFE2F3);
  static const Color inverseOnSurface    = Color(0xFF2C303D);

  static const Color outline             = Color(0xFF8C90A0);
  static const Color outlineVariant      = Color(0xFF424655);

  static const Color error               = Color(0xFFFFB4AB);
  static const Color onError             = Color(0xFF690005);
  static const Color errorContainer      = Color(0xFF93000A);
  static const Color onErrorContainer    = Color(0xFFFFDAD6);

  static const Color surfaceTint         = Color(0xFFB0C6FF);

  static const Color textPrimary         = onSurface;
  static const Color textSecondary       = onSurfaceVariant;
  static const Color textMuted           = outline;
  static const Color success             = Color(0xFF10B981);
  static const Color border              = outlineVariant;

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryContainer, primary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [tertiaryContainer, tertiary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static BoxDecoration glassCard({
    BorderRadius? borderRadius,
    Color? borderColor,
  }) {
    return BoxDecoration(
      color: const Color(0xFF1B1F2C).withValues(alpha: 0.6),
      borderRadius: borderRadius ?? AppSpacing.borderRadiusXl,
      border: Border.all(
        color: borderColor ?? Colors.white.withValues(alpha: 0.12),
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.1),
          blurRadius: 30,
          spreadRadius: 0,
        ),
      ],
    );
  }
}

class AppTypography {
  AppTypography._();

  static TextStyle get displayLg => GoogleFonts.inter(
        fontSize: 48,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.02 * 48,
        height: 1.1,
        color: AppColors.onSurface,
      );

  static TextStyle get headlineLg => GoogleFonts.inter(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.01 * 32,
        height: 1.2,
        color: AppColors.onSurface,
      );

  static TextStyle get headlineMd => GoogleFonts.inter(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: AppColors.onSurface,
      );

  static TextStyle get bodyLg => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        height: 1.6,
        color: AppColors.onSurface,
      );

  static TextStyle get bodyMd => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.6,
        color: AppColors.onSurface,
      );

  static TextStyle get dataLg => GoogleFonts.inter(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.03 * 28,
        height: 1.0,
        color: AppColors.onSurface,
      );

  static TextStyle get labelCaps => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.08 * 12,
        height: 1.0,
        color: AppColors.onSurface,
      );

  static TextStyle get display    => headlineLg;
  static TextStyle get heading    => headlineMd;
  static TextStyle get subheading => bodyLg.copyWith(fontWeight: FontWeight.w500);
  static TextStyle get body       => bodyMd.copyWith(color: AppColors.textSecondary);
  static TextStyle get caption    => labelCaps.copyWith(color: AppColors.textMuted);
  static TextStyle get button     => labelCaps.copyWith(color: Colors.white);
}

class AppSpacing {
  AppSpacing._();

  static const double base           = 4.0;
  static const double xs             = 8.0;
  static const double sm             = 16.0;
  static const double md             = 24.0;
  static const double lg             = 40.0;
  static const double xl             = 64.0;
  static const double marginMobile   = 20.0;
  static const double marginDesktop  = 120.0;
  static const double gutter         = 16.0;

  static const BorderRadius borderRadiusSm = BorderRadius.all(Radius.circular(4.0));
  static const BorderRadius borderRadiusMd = BorderRadius.all(Radius.circular(8.0));
  static const BorderRadius borderRadiusLg = BorderRadius.all(Radius.circular(12.0));
  static const BorderRadius borderRadiusXl = BorderRadius.all(Radius.circular(16.0));
  static const BorderRadius borderRadiusFull = BorderRadius.all(Radius.circular(9999.0));
}
