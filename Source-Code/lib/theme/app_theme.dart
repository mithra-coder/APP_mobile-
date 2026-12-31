import 'package:material_ui/material_ui.dart';

/// Warm, earthy Material 3 theme inspired by Indian traditional craft:
/// terracotta clay, turmeric marigold, peacock teal, and handloom sandstone.
abstract final class AppTheme {
  // Core earthy pigments
  static const Color terracotta = Color(0xFFA34A28);
  static const Color deepTerracotta = Color(0xFF7A3219);
  static const Color turmericGold = Color(0xFFC88A1E);
  static const Color peacockTeal = Color(0xFF1F6368);
  static const Color sandstone = Color(0xFFFAF5EC);
  static const Color warmCream = Color(0xFFF2E7D5);
  static const Color sandBorder = Color(0xFFDFCEB4);
  static const Color deepWalnut = Color(0xFF2B1D16);
  static const Color mutedClay = Color(0xFF6B5346);

  // Dark carved-teak pigments
  static const Color carvedTeak = Color(0xFF1A1411);
  static const Color warmUmber = Color(0xFF261E19);
  static const Color darkBorder = Color(0xFF42332A);
  static const Color softParchment = Color(0xFFF5EADF);
  static const Color darkTerracotta = Color(0xFFE8A07E);
  static const Color darkTurmeric = Color(0xFFF0C060);
  static const Color darkPeacock = Color(0xFF7CC4C8);

  static const List<String> _displayFontFallback = [
    'Georgia',
    'Noto Serif',
    'Times New Roman',
    'serif',
  ];

  static const List<String> _bodyFontFallback = [
    'Noto Sans',
    'Roboto',
    'sans-serif',
  ];

  static TextTheme _buildTextTheme(Color primaryText, Color secondaryText) {
    return TextTheme(
      headlineLarge: TextStyle(
        color: primaryText,
        fontSize: 30,
        fontWeight: FontWeight.w800,
        height: 1.2,
        letterSpacing: 0.2,
        fontFamilyFallback: _displayFontFallback,
      ),
      headlineMedium: TextStyle(
        color: primaryText,
        fontSize: 26,
        fontWeight: FontWeight.w800,
        height: 1.25,
        letterSpacing: 0.2,
        fontFamilyFallback: _displayFontFallback,
      ),
      headlineSmall: TextStyle(
        color: primaryText,
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.28,
        letterSpacing: 0.15,
        fontFamilyFallback: _displayFontFallback,
      ),
      titleLarge: TextStyle(
        color: primaryText,
        fontSize: 19,
        fontWeight: FontWeight.w700,
        height: 1.3,
        letterSpacing: 0.1,
        fontFamilyFallback: _displayFontFallback,
      ),
      titleMedium: TextStyle(
        color: primaryText,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.35,
        letterSpacing: 0.15,
        fontFamilyFallback: _bodyFontFallback,
      ),
      titleSmall: TextStyle(
        color: secondaryText,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.35,
        letterSpacing: 0.2,
        fontFamilyFallback: _bodyFontFallback,
      ),
      bodyLarge: TextStyle(
        color: primaryText,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        letterSpacing: 0.1,
        fontFamilyFallback: _bodyFontFallback,
      ),
      bodyMedium: TextStyle(
        color: secondaryText,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.5,
        letterSpacing: 0.15,
        fontFamilyFallback: _bodyFontFallback,
      ),
      labelLarge: TextStyle(
        color: primaryText,
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: 0.3,
        fontFamilyFallback: _bodyFontFallback,
      ),
      labelMedium: TextStyle(
        color: secondaryText,
        fontSize: 12,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: 0.6,
        fontFamilyFallback: _bodyFontFallback,
      ),
    );
  }

  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: terracotta,
      primary: terracotta,
      onPrimary: const Color(0xFFFFFAF2),
      secondary: turmericGold,
      onSecondary: const Color(0xFF2B1D16),
      tertiary: peacockTeal,
      onTertiary: const Color(0xFFF6FCFC),
      surface: sandstone,
      onSurface: deepWalnut,
      onSurfaceVariant: mutedClay,
      outline: sandBorder,
      outlineVariant: const Color(0xFFE8DAC6),
      surfaceContainerLowest: const Color(0xFFFFFCF7),
      surfaceContainerLow: warmCream,
      surfaceContainer: const Color(0xFFEBDCC6),
      surfaceContainerHigh: const Color(0xFFE3D1B6),
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: sandstone,
      textTheme: _buildTextTheme(deepWalnut, mutedClay),
      appBarTheme: const AppBarTheme(
        backgroundColor: sandstone,
        foregroundColor: deepWalnut,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: warmCream,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: sandBorder, width: 1),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: const Color(0xFFF5ECDD),
        surfaceTintColor: Colors.transparent,
        indicatorColor: terracotta.withValues(alpha: 0.16),
        elevation: 0,
        height: 70,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: warmCream,
        selectedColor: terracotta,
        secondarySelectedColor: terracotta,
        side: const BorderSide(color: sandBorder),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        labelStyle: const TextStyle(
          color: deepWalnut,
          fontWeight: FontWeight.w600,
        ),
        secondaryLabelStyle: const TextStyle(
          color: Color(0xFFFFFAF2),
          fontWeight: FontWeight.w700,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFFFFCF7),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: sandBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: sandBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: terracotta, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: deepWalnut,
        contentTextStyle: const TextStyle(color: sandstone),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      dividerTheme: const DividerThemeData(color: sandBorder, thickness: 1),
    );
  }

  static ThemeData get dark {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: terracotta,
      primary: darkTerracotta,
      onPrimary: const Color(0xFF2D160D),
      secondary: darkTurmeric,
      onSecondary: const Color(0xFF2B1D0A),
      tertiary: darkPeacock,
      onTertiary: const Color(0xFF0B2426),
      surface: carvedTeak,
      onSurface: softParchment,
      onSurfaceVariant: const Color(0xFFCBBBA8),
      outline: darkBorder,
      outlineVariant: const Color(0xFF352A22),
      surfaceContainerLowest: const Color(0xFF140F0D),
      surfaceContainerLow: warmUmber,
      surfaceContainer: const Color(0xFF302620),
      surfaceContainerHigh: const Color(0xFF3A2F27),
      brightness: Brightness.dark,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: carvedTeak,
      textTheme: _buildTextTheme(softParchment, const Color(0xFFCBBBA8)),
      appBarTheme: const AppBarTheme(
        backgroundColor: carvedTeak,
        foregroundColor: softParchment,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: warmUmber,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: darkBorder, width: 1),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: const Color(0xFF211A15),
        surfaceTintColor: Colors.transparent,
        indicatorColor: darkTerracotta.withValues(alpha: 0.22),
        elevation: 0,
        height: 70,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: warmUmber,
        selectedColor: darkTerracotta,
        secondarySelectedColor: darkTerracotta,
        side: const BorderSide(color: darkBorder),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        labelStyle: const TextStyle(
          color: softParchment,
          fontWeight: FontWeight.w600,
        ),
        secondaryLabelStyle: const TextStyle(
          color: Color(0xFF2D160D),
          fontWeight: FontWeight.w700,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: warmUmber,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: darkBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: darkBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: darkTerracotta, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: const Color(0xFF3A2F27),
        contentTextStyle: const TextStyle(color: softParchment),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      dividerTheme: const DividerThemeData(color: darkBorder, thickness: 1),
    );
  }
}
