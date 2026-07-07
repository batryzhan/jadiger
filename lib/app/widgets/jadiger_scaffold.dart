import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// App-level `Scaffold` с верхним заголовком и нижним таб-баром дизайн-системы.
///
/// Используется как общий каркас для всех основных экранов, чтобы верх
/// (AppBar по дизайн-системе: canvas-фон, ink-текст) и низ
/// (нижний таб-бар из роутера) были единообразны.
class JadigerScaffold extends StatelessWidget {
  const JadigerScaffold({
    super.key,
    required this.body,
    this.title,
    this.titleWidget,
    this.actions,
    this.floatingActionButton,
    this.backgroundColor = AppColors.canvas,
    this.appBarBackgroundColor,
    this.bottom,
  });

  final Widget body;
  final String? title;
  final Widget? titleWidget;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final Color backgroundColor;

  /// Если null — берётся `canvas`. Задаётся `ink` для тёмных секций.
  final Color? appBarBackgroundColor;
  final PreferredSizeWidget? bottom;

  @override
  Widget build(BuildContext context) {
    final dark = appBarBackgroundColor == AppColors.ink;
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: (title == null && titleWidget == null && actions == null)
          ? null
          : AppBar(
              backgroundColor: appBarBackgroundColor ?? AppColors.canvas,
              foregroundColor: dark ? AppColors.canvas : AppColors.ink,
              title: titleWidget ??
                  (title != null
                      ? Text(
                          title!,
                          style: AppTypography.h3().copyWith(
                            color: dark ? AppColors.canvas : AppColors.ink,
                          ),
                        )
                      : null),
              actions: actions,
              bottom: bottom,
            ),
      body: body,
      floatingActionButton: floatingActionButton,
    );
  }
}

/// Заголовок секции-героя на тёмном (ink) AppBar — eyebrow + display.
class HeroAppBarTitle extends StatelessWidget {
  const HeroAppBarTitle({super.key, required this.eyebrow, required this.title});
  final String eyebrow;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          eyebrow.toUpperCase(),
          style: AppTypography.label().copyWith(color: AppColors.gold),
        ),
        const SizedBox(height: 2),
        Text(
          title,
          style: AppTypography.h3().copyWith(color: AppColors.canvas),
        ),
      ],
    );
  }
}
