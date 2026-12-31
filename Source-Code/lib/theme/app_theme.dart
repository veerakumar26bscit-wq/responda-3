import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static const brandBlue = Color(0xFF0D47A1);
  static const brandRed = Color(0xFFC62828);
  static const brandWhite = Color(0xFFFFFFFF);

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: brandBlue,
      brightness: Brightness.light,
      primary: brandBlue,
      onPrimary: brandWhite,
      secondary: brandRed,
      onSecondary: brandWhite,
      tertiary: const Color(0xFF1565C0),
      surface: brandWhite,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: const Color(0xFFF6F8FC),
      cardTheme: const CardThemeData(
        elevation: 0,
        color: brandWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
      ),
    );
  }

  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: brandBlue,
      brightness: Brightness.dark,
      primary: const Color(0xFF64B5F6),
      secondary: const Color(0xFFEF5350),
      tertiary: const Color(0xFF42A5F5),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: const Color(0xFF0B1220),
      cardTheme: const CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
      ),
    );
  }
}
