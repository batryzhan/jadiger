import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../app/widgets/widgets.dart';
import '../../data/mock_data.dart';
import '../../data/models.dart';

/// Экран деталей единицы контента (Тарих → ...).
///
/// Показывает полный текст + карту гео-контекста исторического события.
class LearnDetailScreen extends StatelessWidget {
  const LearnDetailScreen({super.key, required this.itemId});

  final String itemId;

  static String route(String id) => '/learn/detail/$id';

  @override
  Widget build(BuildContext context) {
    final item = MockData.allLearn.firstWhere((i) => i.id == itemId);
    return JadigerScaffold(
      title: item.category.kkLabel,
      backgroundColor: AppColors.canvas,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 48),
        children: [
          Text(
            item.subtitle,
            style: AppTypography.label().copyWith(color: AppColors.gold),
          ),
          const SizedBox(height: 8),
          Text(
            item.title,
            style: AppTypography.displayLg().copyWith(color: AppColors.ink),
          ),
          const SizedBox(height: 12),
          Text(
            item.summary,
            style: AppTypography.lead().copyWith(color: AppColors.inkSoft),
          ),
          const SizedBox(height: 8),
          const Divider(),
          const SizedBox(height: 24),
          for (final para in item.body) ...[
            Text(
              para,
              style: AppTypography.body().copyWith(color: AppColors.ink),
            ),
            const SizedBox(height: 16),
          ],
          if (item.geo != null) ...[
            const SizedBox(height: 16),
            GeoContextCard(
              point: GeoPointVM(
                name: item.geo!.name,
                position: item.geo!.position,
                description: item.geo!.description,
              ),
            ),
          ],
          const SizedBox(height: 32),
          // CTA к баттлу по этой теме.
          Text(
            'Осы тақырыпта баттл өткізгің келе ме?',
            style: AppTypography.body().copyWith(color: AppColors.ink),
          ),
          const SizedBox(height: 12),
          JadigerButton(
            label: 'Баттл бастау',
            style: JadigerButtonStyle.secondary,
            icon: Icons.mic_none_outlined,
            expanded: true,
            onPressed: () => context.go('/battle'),
          ),
        ],
      ),
    );
  }
}
