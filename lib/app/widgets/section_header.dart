import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// `section-header` — eyebrow-метка (uppercase tracked label) + h2 заголовок.
///
/// Из `DESIGN.MD`: uppercase tracked labels сигнализируют «eyebrow»-контент —
/// всегда мелкие, всегда широко трекаемые, вводят секцию/категорию.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.trailing,
    this.alignment = CrossAxisAlignment.start,
  });

  final String eyebrow;
  final String title;
  final Widget? trailing;
  final CrossAxisAlignment alignment;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: alignment,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                eyebrow.toUpperCase(),
                style: AppTypography.label().copyWith(color: AppColors.gold),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: AppTypography.h2().copyWith(color: AppColors.ink),
              ),
            ],
          ),
        ),
        if (trailing != null) ...[trailing!],
      ],
    );
  }
}
