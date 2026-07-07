import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_typography.dart';

/// Сборка `ThemeData` из дизайн-системы `DESIGN.MD`.
///
/// Ключевые правила:
/// - primary = ink (тёплый near-black), вторичный = золото.
/// - Кнопки — pill (full rounded); карточки/инпуты — 10–20px.
/// - Тени ≤4–6% opacity; разделение — через hairline-границы и
///   чередование поверхностей (white → parchment → ink).
/// - Фокус инпутов — граница в золото 1.5px, без glow/shadow.
class AppTheme {
  const AppTheme._();

  static ThemeData light() {
    final scheme = const ColorScheme.light(
      primary: AppColors.ink,
      onPrimary: AppColors.canvas,
      secondary: AppColors.gold,
      onSecondary: AppColors.canvas,
      surface: AppColors.canvas,
      onSurface: AppColors.ink,
      error: AppColors.error,
      onError: AppColors.canvas,
    );

    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.canvas,
      useMaterial3: true,
      textTheme: AppTypography.textTheme(),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.canvas,
        foregroundColor: AppColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      // Кнопки — pill (действия получают full-rounded).
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.ink,
          foregroundColor: AppColors.canvas,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          minimumSize: const Size(0, 48),
          textStyle: AppTypography.buttonLabel(),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.ink,
          side: const BorderSide(color: AppColors.ink, width: 1),
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 27, vertical: 13),
          minimumSize: const Size(0, 48),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.gold,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        ),
      ),
      // Поля ввода: hairline-граница → золото 1.5px на фокусе.
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.canvas,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.hairline, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.hairline, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.gold, width: 1.5),
        ),
        labelStyle:
            AppTypography.bodySm().copyWith(color: AppColors.inkMuted),
        hintStyle: AppTypography.bodySm().copyWith(color: AppColors.inkMuted),
      ),
      // Карточки: hairline + едва заметная ambient-тень (≤4%).
      cardTheme: CardThemeData(
        color: AppColors.canvas,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: AppColors.hairline, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.hairline,
        thickness: 1,
        space: 1,
      ),
      // Полноценные pill-чипы/бейджи.
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.goldTint16,
        labelStyle:
            AppTypography.label().copyWith(color: AppColors.gold),
        side: BorderSide.none,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.canvas,
        elevation: 0,
        height: 64,
        indicatorColor: AppColors.goldTint16,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return AppTypography.caption().copyWith(
            color: selected ? AppColors.ink : AppColors.inkMuted,
            fontWeight: FontWeight.w600,
          );
        }),
      ),
      // Лёгкие, едва заметные тени — глубина предлагается, а не разыгрывается.
      shadowColor: const Color(0x0A1F1A13),
      // Прогресс-индикатор: hairline-трек → золото-fill.
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.gold,
        linearTrackColor: AppColors.hairline,
        linearMinHeight: 6,
        borderRadius: BorderRadius.all(Radius.circular(4)),
      ),
      iconTheme: const IconThemeData(color: AppColors.ink, size: 24),
    );
  }
}
