import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../app/widgets/widgets.dart';

/// Баттл (Battle) — описание флагман-фичи + вход в мок-флоу.
///
/// Показывает 4 этапа алгоритма из README, gold CTA «Баттл бастау».
class BattleScreen extends StatelessWidget {
  const BattleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return JadigerScaffold(
      title: 'Баттл',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 48),
        children: [
          JadigerCard(
            style: JadigerCardStyle.darkFeature,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'JADIGER BATTLE',
                  style:
                      AppTypography.label().copyWith(color: AppColors.gold),
                ),
                const SizedBox(height: 12),
                Text(
                  'Дауыстық интеллектуалды сайыс',
                  style: AppTypography.displayLg()
                      .copyWith(color: AppColors.canvas),
                ),
                const SizedBox(height: 12),
                Text(
                  'ЖИ сұрақ қояды — сен және қарсыласың дауыспен жауап бересің. '
                  'Жауаптарды Alem STT мәтінге түрлендіреді, ал LLM '
                  'фактілік тереңдікке қарай бағалайды.',
                  style:
                      AppTypography.lead().copyWith(color: AppColors.parchment),
                ),
                const SizedBox(height: 24),
                JadigerButton(
                  label: 'Баттл бастау',
                  style: JadigerButtonStyle.gold,
                  icon: Icons.play_arrow_rounded,
                  expanded: true,
                  onPressed: () => context.go('/battle/flow'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          SectionHeader(
            eyebrow: 'Алгоритм',
            title: 'Баттл қалай өтеді',
          ),
          const SizedBox(height: 8),
          const _Step(
            num: 1,
            title: 'Ауызша дуэль',
            body:
                'Екі ойыншы реалды уақытта тарихи сұраққа қысқаша баяндама айтады.',
          ),
          const _Step(
            num: 2,
            title: 'ЖИ өңдеуі (Alem STT)',
            body:
                'Дауыс жазбасы қазақ тілінің фонетикасын ескере отырып мәтінге айналады.',
          ),
          const _Step(
            num: 3,
            title: 'Семантикалық талдау',
            body:
                'LLM жауапты фактілердің саны, дәлдігі және құрылымы бойынша бағалайды.',
            hasGeo: true,
          ),
          const _Step(
            num: 4,
            title: 'Рейтинг',
            body:
                'Ұпай есептеліп, жеңімпаз анықталады — нәтиже Leaderboard-қа түседі.',
          ),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.num,
    required this.title,
    required this.body,
    this.hasGeo = false,
  });

  final int num;
  final String title;
  final String body;
  final bool hasGeo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StatusDot(complete: num < 4, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$num. $title',
                  style: AppTypography.h3().copyWith(color: AppColors.ink),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style:
                      AppTypography.bodySm().copyWith(color: AppColors.inkMuted),
                ),
                if (hasGeo) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.map_outlined,
                          size: 14, color: AppColors.gold),
                      const SizedBox(width: 6),
                      Text(
                        'Картада гео-контекст',
                        style: AppTypography.caption()
                            .copyWith(color: AppColors.gold),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
