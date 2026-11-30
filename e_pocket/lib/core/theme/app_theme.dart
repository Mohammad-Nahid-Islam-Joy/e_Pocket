import 'package:e_pocket/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData get light {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.ink,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.ink,
          onPrimary: AppColors.white,

          surface: AppColors.white,
          onSurface: AppColors.ink,

          error: AppColors.expense,
          onError: AppColors.white,

          outline: AppColors.border,
        );

    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.bg,
    );

    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        displayLarge: const TextStyle(
          color: AppColors.ink,
          fontSize: 40,
          fontWeight: FontWeight.w700,
        ),

        headlineLarge: const TextStyle(
          color: AppColors.ink,
          fontSize: 29,
          fontWeight: FontWeight.w700,
        ),

        headlineMedium: const TextStyle(
          color: AppColors.ink,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),

        headlineSmall: const TextStyle(
          color: AppColors.ink,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),

        bodyLarge: const TextStyle(color: AppColors.ink, fontSize: 16),

        bodyMedium: const TextStyle(color: AppColors.secondary, fontSize: 14),

        bodySmall: const TextStyle(color: AppColors.muted, fontSize: 12),

        labelLarge: const TextStyle(
          color: AppColors.ink,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),

        labelMedium: const TextStyle(
          color: AppColors.secondary,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),

        labelSmall: const TextStyle(color: AppColors.muted, fontSize: 12),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.ink,
          foregroundColor: AppColors.white,
          disabledBackgroundColor: AppColors.soft,
          disabledForegroundColor: AppColors.muted,

          padding: EdgeInsets.all(16),
          shadowColor: AppColors.transparent,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),

          textStyle: const TextStyle(fontSize: 14, fontWeight: .w600),

          minimumSize: const Size(double.infinity, 54),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.ink,

          textStyle: const TextStyle(fontSize: 14, fontWeight: .w600),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.ink,
          backgroundColor: AppColors.white,
          side: const BorderSide(color: AppColors.border),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),

          textStyle: TextStyle(fontSize: 14, fontWeight: .w600),

          minimumSize: const Size(double.infinity, 54),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.white,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),

        hintStyle: TextStyle(color: AppColors.muted, fontSize: 14),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.ink, width: 2.5),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.expense, width: 2.5),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.expense, width: 2.5),
        ),

        errorStyle: TextStyle(color: AppColors.expense, fontSize: 12),
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.ink,
        scrolledUnderElevation: 0,
        surfaceTintColor: AppColors.transparent,

        titleTextStyle: const TextStyle(
          color: AppColors.ink,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),

        iconTheme: const IconThemeData(color: AppColors.ink),
      ),
    );
  }
}
