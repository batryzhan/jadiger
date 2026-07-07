import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Иерархия типографики из `DESIGN.MD`.
///
/// Правила системы:
/// - **Serif (Playfair Display)** — только для display-заголовков (≥30px).
///   Везде остальном — функциональный **sans (Inter)**.
/// - Лестница весов **400 / 600 / 700** — 500 намеренно пропущен.
/// - Отрицательный трекинг только на display-размерах.
/// - line-height растёт с уменьшением размера (display → tight, body → airy).
///
/// Стили сами не задают цвет текста — он наследуется из `ThemeData.textTheme`
/// (по умолчанию `onSurface`), а на тёмных поверхностях перекрашивается
/// вручную через `.copyWith(color: ...)`.
abstract final class AppTypography {
  // --- Display (serif — Playfair Display) ---
  /// 56 / 600 / 1.08 / −0.4 — landing hero.
  static TextStyle displayHero() => GoogleFonts.playfairDisplay(
        fontSize: 56,
        fontWeight: FontWeight.w600,
        height: 1.08,
        letterSpacing: -0.4,
      );
  /// 40 / 600 / 1.15 / −0.2 — section headlines.
  static TextStyle displayLg() => GoogleFonts.playfairDisplay(
        fontSize: 40,
        fontWeight: FontWeight.w600,
        height: 1.15,
        letterSpacing: -0.2,
      );

  // --- Functional (sans — Inter) ---
  /// 30 / 600 / 1.2 / −0.2 — app/screen title.
  static TextStyle h1() => GoogleFonts.inter(
        fontSize: 30,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: -0.2,
      );
  /// 24 / 600 / 1.28 / −0.1 — section title.
  static TextStyle h2() => GoogleFonts.inter(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 1.28,
        letterSpacing: -0.1,
      );
  /// 19 / 600 / 1.3 — card / module title.
  static TextStyle h3() => GoogleFonts.inter(
        fontSize: 19,
        fontWeight: FontWeight.w600,
        height: 1.3,
      );
  /// 20 / 400 / 1.5 — hero subcopy, pull-quotes.
  static TextStyle lead() => GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w400,
        height: 1.5,
      );
  /// 16 / 400 / 1.6 — body paragraph.
  static TextStyle body() => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.6,
      );
  /// 14 / 400 / 1.55 — secondary copy.
  static TextStyle bodySm() => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.55,
      );
  /// 13 / 600 / 1.3 / +0.6 — eyebrow-метки (вызывай с .copyWith(letterSpacing)).
  static TextStyle label() => GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        height: 1.3,
        letterSpacing: 0.6,
      );
  /// 12 / 400 / 1.4 / +0.1 — fine print.
  static TextStyle caption() => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 1.4,
        letterSpacing: 0.1,
      );
  /// 15 / 600 / 1.2 / +0.2 — button text.
  static TextStyle buttonLabel() => GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: 0.2,
      );
  /// 34 / 700 / 1.1 / −0.2 — крупный числовой readout.
  static TextStyle statDisplay() => GoogleFonts.inter(
        fontSize: 34,
        fontWeight: FontWeight.w700,
        height: 1.1,
        letterSpacing: -0.2,
      );

  /// Маппинг в стандартные слоты `TextTheme` (цвета наследует ThemeData).
  static TextTheme textTheme() => GoogleFonts.interTextTheme(
        const TextTheme(
          displayLarge: TextStyle(
            fontSize: 56,
            fontWeight: FontWeight.w600,
            height: 1.08,
            letterSpacing: -0.4,
          ),
          displayMedium: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.w600,
            height: 1.15,
            letterSpacing: -0.2,
          ),
          headlineLarge: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w600,
            height: 1.2,
            letterSpacing: -0.2,
          ),
          headlineMedium: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            height: 1.28,
            letterSpacing: -0.1,
          ),
          headlineSmall: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w600,
            height: 1.3,
          ),
          titleLarge: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w600,
            height: 1.3,
          ),
          bodyLarge: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w400,
            height: 1.5,
          ),
          bodyMedium: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            height: 1.6,
          ),
          bodySmall: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            height: 1.55,
          ),
          labelLarge: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            height: 1.2,
            letterSpacing: 0.2,
          ),
          labelMedium: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            height: 1.3,
            letterSpacing: 0.6,
          ),
          labelSmall: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            height: 1.4,
            letterSpacing: 0.1,
          ),
        ),
      ).copyWith(
        // Display-слоты — единственное место с serif (Playfair Display).
        displayLarge: GoogleFonts.playfairDisplay(
          fontSize: 56,
          fontWeight: FontWeight.w600,
          height: 1.08,
          letterSpacing: -0.4,
        ),
        displayMedium: GoogleFonts.playfairDisplay(
          fontSize: 40,
          fontWeight: FontWeight.w600,
          height: 1.15,
          letterSpacing: -0.2,
        ),
      );
}
