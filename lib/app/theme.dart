import 'package:flutter/material.dart';

// Custom color extension
@immutable
class CustomColors extends ThemeExtension<CustomColors> {
  const CustomColors({
    required this.success,
    required this.warning,
    required this.info,
    required this.cardBackground,
    required this.shimmerBase,
    required this.shimmerHighlight,
    required this.favorite,
    required this.favoriteLight,
    required this.surfaceVariant,
    required this.outline,
  });

  final Color success;
  final Color warning;
  final Color info;
  final Color cardBackground;
  final Color shimmerBase;
  final Color shimmerHighlight;
  final Color favorite;
  final Color favoriteLight;
  final Color surfaceVariant;
  final Color outline;

  @override
  CustomColors copyWith({
    Color? success,
    Color? warning,
    Color? info,
    Color? cardBackground,
    Color? shimmerBase,
    Color? shimmerHighlight,
    Color? favorite,
    Color? favoriteLight,
    Color? surfaceVariant,
    Color? outline,
  }) {
    return CustomColors(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      info: info ?? this.info,
      cardBackground: cardBackground ?? this.cardBackground,
      shimmerBase: shimmerBase ?? this.shimmerBase,
      shimmerHighlight: shimmerHighlight ?? this.shimmerHighlight,
      favorite: favorite ?? this.favorite,
      favoriteLight: favoriteLight ?? this.favoriteLight,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      outline: outline ?? this.outline,
    );
  }

  @override
  CustomColors lerp(ThemeExtension<CustomColors>? other, double t) {
    if (other is! CustomColors) {
      return this;
    }
    return CustomColors(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      info: Color.lerp(info, other.info, t)!,
      cardBackground: Color.lerp(cardBackground, other.cardBackground, t)!,
      shimmerBase: Color.lerp(shimmerBase, other.shimmerBase, t)!,
      shimmerHighlight: Color.lerp(
        shimmerHighlight,
        other.shimmerHighlight,
        t,
      )!,
      favorite: Color.lerp(favorite, other.favorite, t)!,
      favoriteLight: Color.lerp(favoriteLight, other.favoriteLight, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
    );
  }

  // Light theme colors
  static const CustomColors light = CustomColors(
    success: Color(0xFF4CAF50),
    warning: Color(0xFFFF9800),
    info: Color(0xFF2196F3),
    cardBackground: Color(0xFFFFFFFF),
    shimmerBase: Color(0xFFE0E0E0),
    shimmerHighlight: Color(0xFFF5F5F5),
    favorite: Color(0xFFE53E3E),
    favoriteLight: Color(0xFFFC8181),
    surfaceVariant: Color(0xFFF7F7F8),
    outline: Color(0xFFE5E7EB),
  );

  // Dark theme colors
  static const CustomColors dark = CustomColors(
    success: Color(0xFF66BB6A),
    warning: Color(0xFFFFB74D),
    info: Color(0xFF2196F3), // Vibrant red instead of blue
    cardBackground: Color(0xFF0A0A0A), // Very dark black for cards
    shimmerBase: Color(0xFF1A1A1A), // Dark gray for shimmer
    shimmerHighlight: Color(0xFF0A0A0A), // Very dark for shimmer highlight
    favorite: Color(0xFFFF4444), // Vibrant red for favorites
    favoriteLight: Color(0xFFFF6B6B), // Lighter vibrant red
    surfaceVariant: Color(0xFF0A0A0A), // Very dark black for surface variants
    outline: Color(0xFF1A1A1A), // Dark gray for outlines
  );
}

class AppTheme {
  // Color palette - Light theme optimized
  static const Color lightPrimaryColor = Color(0xFF1976D2);
  static const Color lightSecondaryColor = Color(0xFFE91E63);
  static const Color lightBackgroundColor = Color(0xFFFFFFFF);
  static const Color lightSurfaceColor = Color(0xFFFFFFFF);
  static const Color lightOnSurfaceColor = Color(0xFF0B0F13);
  static const Color lightOnBackgroundColor = Color(0xFF0B0F13);

  // Color palette - Dark theme optimized
  static const Color darkPrimaryColor = Color(0xFFFF4444); // Vibrant red instead of blue
  static const Color darkSecondaryColor = Color(0xFFFF6B6B); // Vibrant red instead of pink
  static const Color darkBackgroundColor = Color(0xFF000000); // Pure black
  static const Color darkSurfaceColor = Color(0xFF0A0A0A); // Very dark black
  static const Color darkOnSurfaceColor = Color(0xFFFFFFFF); // Pure white for main text
  static const Color darkOnBackgroundColor = Color(0xFFFFFFFF); // Pure white for main text

  // Typography
  static const TextTheme textTheme = TextTheme(
    displayLarge: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      letterSpacing: -0.5,
      fontFamily: 'Roboto',
    ),
    displayMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.bold,
      letterSpacing: -0.5,
      fontFamily: 'Roboto',
    ),
    displaySmall: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.25,
      fontFamily: 'Roboto',
    ),
    headlineLarge: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.25,
      fontFamily: 'Roboto',
    ),
    headlineMedium: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w500,
      letterSpacing: 0,
      fontFamily: 'Roboto',
    ),
    headlineSmall: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w500,
      letterSpacing: 0,
      fontFamily: 'Roboto',
    ),
    titleLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.15,
      fontFamily: 'Roboto',
    ),
    titleMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.1,
      fontFamily: 'Roboto',
    ),
    titleSmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.1,
      fontFamily: 'Roboto',
    ),
    bodyLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.5,
      fontFamily: 'Roboto',
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.25,
      fontFamily: 'Roboto',
    ),
    bodySmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.4,
      fontFamily: 'Roboto',
    ),
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.1,
      fontFamily: 'Roboto',
    ),
    labelMedium: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
      fontFamily: 'Roboto',
    ),
    labelSmall: TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
      fontFamily: 'Roboto',
    ),
  );

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: lightPrimaryColor,
      onPrimary: Colors.white,
      secondary: lightSecondaryColor,
      onSecondary: Colors.white,
      error: const Color(0xFFB00020),
      onError: Colors.white,
      surface: lightSurfaceColor,
      onSurface: lightOnSurfaceColor,
      surfaceContainerHighest: const Color(0xFFF7F7F8),
      onSurfaceVariant: const Color(0xFF475467),
      outline: const Color(0xFFE5E7EB),
      outlineVariant: const Color(0xFFE5E7EB),
      shadow: Colors.black.withValues(alpha: 0.1),
      scrim: Colors.black.withValues(alpha: 0.1),
      inverseSurface: const Color(0xFF0B0F13),
      onInverseSurface: const Color(0xFFF7F7F8),
      inversePrimary: const Color(0xFF90CAF9),
      surfaceTint: lightPrimaryColor,
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Roboto',
      colorScheme: colorScheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: colorScheme.surface,
        surfaceTintColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        titleTextStyle: textTheme.headlineSmall?.copyWith(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: IconThemeData(color: colorScheme.onSurface),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed,
        backgroundColor: colorScheme.surface,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurface.withValues(alpha: 0.6),
        elevation: 8,
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        color: colorScheme.surface,
        surfaceTintColor: colorScheme.surfaceTint,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      iconTheme: IconThemeData(color: colorScheme.onSurface, size: 24),
      dividerTheme: DividerThemeData(color: colorScheme.outline, thickness: 1),
      extensions: const [CustomColors.light],
    );
  }

  static ThemeData get darkTheme {
    final colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: darkPrimaryColor,
      onPrimary: Colors.black,
      secondary: darkSecondaryColor,
      onSecondary: Colors.black,
      error: const Color(0xFFCF6679),
      onError: Colors.black,
      surface: darkSurfaceColor,
      onSurface: darkOnSurfaceColor,
      surfaceContainerHighest: const Color(0xFF0A0A0A), // Very dark black
      onSurfaceVariant: const Color(0xFF9CA3AF), // Medium gray for secondary text
      outline: const Color(0xFF1A1A1A), // Dark gray for outlines
      outlineVariant: const Color(0xFF1A1A1A), // Dark gray for outline variants
      shadow: Colors.black.withValues(alpha: 0.3),
      scrim: Colors.black.withValues(alpha: 0.3),
      inverseSurface: const Color(0xFFFFFFFF), // White for inverse surface
      onInverseSurface: const Color(0xFF000000), // Black for inverse surface text
      inversePrimary: const Color(0xFF1976D2),
      surfaceTint: darkPrimaryColor,
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Roboto',
      colorScheme: colorScheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        titleTextStyle: textTheme.headlineSmall?.copyWith(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: IconThemeData(color: colorScheme.onSurface),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed,
        backgroundColor: colorScheme.surface,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurface.withValues(alpha: 0.6),
        elevation: 8,
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        color: colorScheme.surface,
        surfaceTintColor: colorScheme.surfaceTint,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      iconTheme: IconThemeData(color: colorScheme.onSurface, size: 24),
      dividerTheme: DividerThemeData(color: colorScheme.outline, thickness: 1),
      extensions: const [CustomColors.dark],
    );
  }
}
