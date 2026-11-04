import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const crimson = Color(0xFF701217);
  static const crimsonDeep = Color(0xFF5A0D11);
  static const ivory = Color(0xFFFDFBF7);
  static const cream = Color(0xFFFAF6EE);
  static const cream2 = Color(0xFFF5EDE0);
  static const blush = Color(0xFFE8C2B8);
  static const blushSoft = Color(0xFFF6E4DD);
  static const gold = Color(0xFFD4AF37);
  static const goldMuted = Color(0xFFC6A05A);
  static const ink = Color(0xFF2B2B2B);
  static const inkSoft = Color(0xFF5C5552);
  static const line = Color(0x29701217);
  static const errorSoft = Color(0xFFFFD7CF);
  static const errorBorder = Color(0xFFF3A090);
}

/// Same colour with a new opacity (0–1).
Color fade(Color c, double opacity) => c.withAlpha((opacity * 255).round());

const kEase = Cubic(0.2, 0.7, 0.2, 1);
const kMaxWidth = 1240.0;

/// Cormorant Garamond — headings, buttons, editorial details.
TextStyle serif(
  double size, {
  FontWeight weight = FontWeight.w500,
  Color color = AppColors.crimson,
  bool italic = false,
  double height = 1.15,
  double spacing = 0,
}) =>
    GoogleFonts.cormorantGaramond(
      fontSize: size,
      fontWeight: weight,
      color: color,
      fontStyle: italic ? FontStyle.italic : FontStyle.normal,
      height: height,
      letterSpacing: spacing,
    );

/// Inter — body copy and UI labels.
TextStyle sans(
  double size, {
  FontWeight weight = FontWeight.w400,
  Color color = AppColors.ink,
  double height = 1.65,
  double spacing = 0,
}) =>
    GoogleFonts.inter(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: spacing,
    );

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.crimson,
      primary: AppColors.crimson,
      surface: AppColors.ivory,
    ),
    scaffoldBackgroundColor: AppColors.ivory,
  );
  return base.copyWith(
    textTheme: GoogleFonts.interTextTheme(base.textTheme),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: AppColors.gold,
      selectionColor: Color(0x55D4AF37),
    ),
  );
}

/// Breakpoints (match the CSS version).
class Bp {
  static double w(BuildContext c) => MediaQuery.sizeOf(c).width;
  static bool isMobile(BuildContext c) => w(c) < 720;
  static bool isTablet(BuildContext c) => w(c) < 1025;
  static bool isWide(BuildContext c) => w(c) >= 1180;
}
