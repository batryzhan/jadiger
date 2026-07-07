import 'package:flutter/material.dart';

/// Дизайн-токены цвета из `DESIGN.MD` (warm-editorial-design-system).
///
/// Два нейтральных (тёплый ink, чистый white) + два тёплых акцента
/// (металлическое золото и мягкий пергамент). Никаких других оттенков
/// в качестве UI-цветов не допускается — золото единственный насыщенный
/// цвет во всей системе, поэтому оно читается как «драгоценность».
abstract final class AppColors {
  // --- Core Neutrals ---
  /// #1F1A13 — основной текст и тёмные поверхности (тёплый near-black).
  static const Color ink = Color(0xFF1F1A13);
  /// #3A332A — на шаг светлее: pressed/active тёмных кнопок.
  static const Color inkSoft = Color(0xFF3A332A);
  /// #6B6255 — вторичный/вспомогательный текст.
  static const Color inkMuted = Color(0xFF6B6255);
  /// #ffffff — доминирующий светлый фон и текст на тёмном.
  static const Color canvas = Color(0xFFFFFFFF);

  // --- Warm Supports ---
  /// #A37E36 — единственный акцент. CTA, ссылки, бейджи, прогресс.
  static const Color gold = Color(0xFFA37E36);
  /// #C6A667 — светлый спутник золота (иконки, лёгкие штрихи).
  static const Color goldSoft = Color(0xFFC6A667);
  /// rgba(163,126,54,0.10) — мягкая подложка за gold-элементами.
  static const Color goldTint10 = Color(0x1AA37E36);
  /// rgba(163,126,54,0.16) — фон gold-бейджей и выбранной строки.
  static const Color goldTint16 = Color(0x29A37E36);
  /// #F4EFE3 — «вторая поверхность», тёплый off-white для ритма.
  static const Color parchment = Color(0xFFF4EFE3);
  /// #EAE2D0 — вложенная поверхность поверх parchment.
  static const Color parchmentDeep = Color(0xFFEAE2D0);

  // --- Structural ---
  /// #E7E1D4 — универсальная граница/разделитель на светлых поверхностях.
  static const Color hairline = Color(0xFFE7E1D4);
  /// rgba(255,255,255,0.14) — разделитель на ink-тёмных поверхностях.
  static const Color hairlineOnDark = Color(0x24FFFFFF);
  /// rgba(31,26,19,0.55) — бэкдроп модалок/дроверов (в тон ink).
  static const Color overlayScrim = Color(0x8C1F1A13);

  // --- Semantic (используются сдержанно) ---
  /// #4B6C4F — приглушённый зелёный, только подтверждения.
  static const Color success = Color(0xFF4B6C4F);
  /// #9C4A3C — приглушённый кирпичный красный, ошибки/деструктив.
  static const Color error = Color(0xFF9C4A3C);
}
