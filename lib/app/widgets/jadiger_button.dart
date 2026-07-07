import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Варианты кнопок из дизайн-системы `DESIGN.MD`.
///
/// Все кнопки — **pill** (full-rounded), это отличает «нажимаемые» элементы
/// от «читаемых» (карточки 10–20px). Золото (`gold`) — самый редкий вариант,
/// зарезервирован для единственного самого важного действия на экране.
enum JadigerButtonStyle {
  /// Ink-фон, белый текст — действие по умолчанию на светлых фонах.
  primary,

  /// Gold-фон, белый текст — единственный «драгоценный» CTA на экране.
  /// Никогда не ставится рядом с другой primary-кнопкой.
  gold,

  /// Прозрачный, 1px ink-граница — парное «менее важное» действие.
  secondary,

  /// Белый фон, ink-текст — зеркало primary на ink-тёмных секциях.
  onDark,

  /// Без фона и границы, только gold-текст — третичное low-emphasis.
  ghost,
}

/// Кнопка дизайн-системы Jadiger.
///
/// Соответствие `DESIGN.MD`:
/// - `button-primary` / `button-gold` / `button-secondary` / `button-on-dark` /
///   `button-ghost` — все pill, padding 14×28, button-label типографика.
/// - Active-state: заливка слегка темнеет (ink → ink-soft), форма не меняется.
class JadigerButton extends StatelessWidget {
  const JadigerButton({
    super.key,
    required this.label,
    this.onPressed,
    this.style = JadigerButtonStyle.primary,
    this.icon,
    this.expanded = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final JadigerButtonStyle style;
  final IconData? icon;

  /// Если `true` — кнопка на всю ширину (mobile-first tap target в app).
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final isOutlined = style == JadigerButtonStyle.secondary;
    final isGhost = style == JadigerButtonStyle.ghost;
    final colors = _resolveColors();

    final shape = const StadiumBorder(
      side: BorderSide(color: Colors.transparent),
    );

    final content = Row(
      mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 18, color: colors.foreground),
          const SizedBox(width: 8),
        ],
        Text(
          label,
          style: AppTypography.buttonLabel().copyWith(
            color: colors.foreground,
          ),
        ),
      ],
    );

    Widget button = Material(
      color: colors.background,
      shape: isOutlined
          ? StadiumBorder(
              side: const BorderSide(color: AppColors.ink, width: 1),
            )
          : shape,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: isGhost
              ? const EdgeInsets.symmetric(horizontal: 8, vertical: 8)
              : const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          child: content,
        ),
      ),
    );

    if (expanded) {
      button = SizedBox(width: double.infinity, child: button);
    }
    return button;
  }

  ({Color background, Color foreground}) _resolveColors() {
    switch (style) {
      case JadigerButtonStyle.primary:
        return (background: AppColors.ink, foreground: AppColors.canvas);
      case JadigerButtonStyle.gold:
        return (background: AppColors.gold, foreground: AppColors.canvas);
      case JadigerButtonStyle.secondary:
        return (background: Colors.transparent, foreground: AppColors.ink);
      case JadigerButtonStyle.onDark:
        return (background: AppColors.canvas, foreground: AppColors.ink);
      case JadigerButtonStyle.ghost:
        return (background: Colors.transparent, foreground: AppColors.gold);
    }
  }
}
