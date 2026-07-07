import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Варианты поверхностей карточек из дизайн-системы `DESIGN.MD`.
enum JadigerCardStyle {
  /// `card-surface` — белый фон, hairline-граница 1px, radius 14,
  /// едва заметная ambient-тень. Контейнер по умолчанию для сгруппированной инфы.
  surface,

  /// `card-parchment` — parchment-фон, без границы (цвет сам разделяет),
  /// radius 20, щедрый padding. Даёт карточке больше тепла/веса.
  parchment,

  /// `card-dark-feature` — полный ink-фон, белый текст. «Флагманская»
  /// карточка в наборе; парная к gold/on-dark кнопке внутри.
  darkFeature,
}

/// Карточка дизайн-системы Jadiger.
///
/// Соответствие `DESIGN.MD`:
/// - Разделение поверхностей не через тень, а через **чередование цветов**
///   (white → parchment → ink). Глубина → от смены поверхности.
/// - Тени ≤4–6% opacity; граница hairline делает основную работу разделения.
class JadigerCard extends StatelessWidget {
  const JadigerCard({
    super.key,
    required this.child,
    this.style = JadigerCardStyle.surface,
    this.padding,
    this.onTap,
    this.radius,
  });

  final Widget child;
  final JadigerCardStyle style;

  /// Если null — берётся дефолт токена из `DESIGN.MD` (24/32/40 по варианту).
  final EdgeInsets? padding;
  final VoidCallback? onTap;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    final def = _resolve();

    return Material(
      color: def.background,
      // Только surface-карточка получает hairline-границу + мягкую тень.
      // Parchment/dark разделяются сами по себе за счёт цвета поверхности.
      shape: def.hasBorder
          ? RoundedRectangleBorder(
              side: const BorderSide(color: AppColors.hairline, width: 1),
              borderRadius: BorderRadius.circular(def.borderRadius),
            )
          : RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(def.borderRadius),
            ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: DefaultTextStyle.merge(
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: def.foreground,
              ),
          child: IconTheme.merge(
            data: IconThemeData(color: def.foreground, size: 24),
            child: Padding(
              padding: padding ?? def.padding,
              child: child,
            ),
          ),
        ),
      ),
    );
  }

  _CardDef _resolve() {
    final r = radius;
    switch (style) {
      case JadigerCardStyle.surface:
        return _CardDef(
          background: AppColors.canvas,
          foreground: AppColors.ink,
          borderRadius: r ?? 14,
          padding: const EdgeInsets.all(24),
          hasBorder: true,
        );
      case JadigerCardStyle.parchment:
        return _CardDef(
          background: AppColors.parchment,
          foreground: AppColors.ink,
          borderRadius: r ?? 20,
          padding: const EdgeInsets.all(32),
          hasBorder: false,
        );
      case JadigerCardStyle.darkFeature:
        return _CardDef(
          background: AppColors.ink,
          foreground: AppColors.canvas,
          borderRadius: r ?? 20,
          padding: const EdgeInsets.all(40),
          hasBorder: false,
        );
    }
  }
}

class _CardDef {
  const _CardDef({
    required this.background,
    required this.foreground,
    required this.borderRadius,
    required this.padding,
    required this.hasBorder,
  });

  final Color background;
  final Color foreground;
  final double borderRadius;
  final EdgeInsets padding;
  final bool hasBorder;
}
