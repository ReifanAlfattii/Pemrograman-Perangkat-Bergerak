import 'package:material_ui/material_ui.dart';

class AppColors {
  static const primary = Color(0xFF0866E8);
  static const background = Color(0xFFF8FAFF);
  static const ink = Color(0xFF101828);
  static const muted = Color(0xFF667085);
  static const border = Color(0xFFE0E7F2);
  static const tint = Color(0xFFDCEEFF);
}

/// White card with a hairline border; shared by every content card.
const cardDecoration = BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.all(Radius.circular(16)),
  border: Border.fromBorderSide(BorderSide(color: AppColors.border)),
);

ThemeData buildTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: AppColors.tint,
    ),
  );
}
