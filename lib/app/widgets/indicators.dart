import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// `badge-gold` — маленький pill, подложка gold-tint 16%, gold-текст.
/// Флаг «новое», «в работе», «рекомендуемое».
class GoldBadge extends StatelessWidget {
  const GoldBadge({super.key, required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: const BoxDecoration(
        color: AppColors.goldTint16,
        borderRadius: BorderRadius.all(Radius.circular(9999)),
      ),
      child: Text(
        label.toUpperCase(),
        style: AppTypography.label().copyWith(color: AppColors.gold),
      ),
    );
  }
}

/// `tag-outline` — прозрачный, hairline-граница, ink-muted-текст.
/// Нейтральная категоризация (фильтры, тематические теги).
class TagOutline extends StatelessWidget {
  const TagOutline({
    super.key,
    required this.label,
    this.selected = false,
    this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bg = selected ? AppColors.goldTint16 : Colors.transparent;
    final fg = selected ? AppColors.gold : AppColors.inkMuted;
    final border =
        selected ? AppColors.gold : AppColors.hairline;

    return Material(
      color: bg,
      shape: StadiumBorder(side: BorderSide(color: border, width: 1)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          child: Text(
            label,
            style: AppTypography.caption().copyWith(color: fg),
          ),
        ),
      ),
    );
  }
}

/// `status-dot-complete` / `status-dot-empty` — бинарный прогресс в списке
/// (шаги, чек-лист, онбординг) без зелёной галочки — палитра остаётся закрытой.
class StatusDot extends StatelessWidget {
  const StatusDot({super.key, required this.complete, this.size = 24});
  final bool complete;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (complete) {
      return Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          color: AppColors.gold,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.check, size: 14, color: AppColors.canvas),
      );
    }
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.transparent,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.hairline, width: 1.5),
      ),
    );
  }
}

/// `progress-track` + `progress-fill-gold` — тонкий hairline-трек с
/// gold-заливкой для любого линейного прогресса.
class JadigerProgressBar extends StatelessWidget {
  const JadigerProgressBar({
    super.key,
    required this.value,
    this.height = 6,
  });

  /// 0.0..1.0.
  final double value;

  final double height;

  @override
  Widget build(BuildContext context) {
    final clamped = value.clamp(0.0, 1.0);
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: LinearProgressIndicator(
        value: clamped,
        minHeight: height,
        backgroundColor: AppColors.hairline,
        valueColor: const AlwaysStoppedAnimation<Color>(AppColors.gold),
      ),
    );
  }
}
