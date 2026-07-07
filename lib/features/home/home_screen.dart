import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../app/widgets/widgets.dart';
import '../../data/mock_data.dart';
import '../../data/models.dart';

/// Басты бет (Home).
///
/// Структура по дизайн-системе:
/// - Hero-карточка «Jadiger Battle» (`card-dark-feature` + `button-gold`).
/// - «Жалғастыру» — карточки прогресса.
/// - Таңдаулы кезеңдер — избранные периоды (`card-surface`).
/// - Күндізгі дәйексөз — quote-block на parchment.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return JadigerScaffold(
      backgroundColor: AppColors.canvas,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
        children: [
          _Header(),
          const SizedBox(height: 24),
          _HeroBattleCard(),
          const SizedBox(height: 32),
          _ContinueSection(),
          const SizedBox(height: 32),
          _FeaturedPeriods(),
          const SizedBox(height: 32),
          _DailyQuote(),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const JadigerLogo(height: 36),
        const Spacer(),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none_rounded),
          color: AppColors.ink,
        ),
      ],
    );
  }
}

class _HeroBattleCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return JadigerCard(
      style: JadigerCardStyle.darkFeature,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const GoldBadge(label: 'Жаңа'),
          const SizedBox(height: 16),
          Text(
            'Jadiger Battle',
            style: AppTypography.displayLg().copyWith(color: AppColors.canvas),
          ),
          const SizedBox(height: 8),
          Text(
            'Дауысыңмен тарихты жаңғырт. ЖИ қойған сұраққа жауап беріп, '
            'жеңімпаз атан.',
            style: AppTypography.lead().copyWith(color: AppColors.parchment),
          ),
          const SizedBox(height: 24),
          JadigerButton(
            label: 'Баттл бастау',
            style: JadigerButtonStyle.gold,
            icon: Icons.mic_none_outlined,
            expanded: true,
            onPressed: () => context.go('/battle'),
          ),
        ],
      ),
    );
  }
}

class _ContinueSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final items = MockData.periods.take(2).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          eyebrow: 'Жалғастыру',
          title: 'Тарихты жалғастыр',
          trailing: TextButton(
            onPressed: () => context.go('/learn'),
            child: Text(
              'Барлығы',
              style: AppTypography.buttonLabel()
                  .copyWith(color: AppColors.gold),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            for (int i = 0; i < items.length; i++) ...[
              Expanded(child: _ProgressCard(period: items[i])),
              if (i < items.length - 1) const SizedBox(width: 12),
            ],
          ],
        ),
      ],
    );
  }
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard({required this.period});
  final Period period;

  @override
  Widget build(BuildContext context) {
    // Мок-прогресс.
    final progress = (period.id.hashCode.abs() % 60 + 20) / 100.0;
    return JadigerCard(
      style: JadigerCardStyle.surface,
      padding: const EdgeInsets.all(16),
      onTap: () => context.go('/learn'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            period.title,
            style: AppTypography.h3().copyWith(color: AppColors.ink),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Text(
            period.years,
            style: AppTypography.caption().copyWith(color: AppColors.inkMuted),
          ),
          const SizedBox(height: 12),
          JadigerProgressBar(value: progress),
        ],
      ),
    );
  }
}

class _FeaturedPeriods extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(eyebrow: 'Кезеңдер', title: 'Алтын Орда дәуірі'),
        const SizedBox(height: 16),
        for (final p in MockData.periods) ...[
          JadigerCard(
            style: JadigerCardStyle.parchment,
            onTap: () => context.go('/learn'),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.years,
                        style: AppTypography.label()
                            .copyWith(color: AppColors.gold),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        p.title,
                        style: AppTypography.h3().copyWith(color: AppColors.ink),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        p.summary,
                        style: AppTypography.bodySm()
                            .copyWith(color: AppColors.inkMuted),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.inkMuted,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _DailyQuote extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return JadigerCard(
      style: JadigerCardStyle.parchment,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'КҮНДІЗГІ ДӘЙЕКСӨЗ',
            style: AppTypography.label().copyWith(color: AppColors.gold),
          ),
          const SizedBox(height: 16),
          Text(
            '«Тарих ұмытылмайды — ол жаңғырады.»',
            style: AppTypography.displayLg().copyWith(color: AppColors.ink),
          ),
          const SizedBox(height: 12),
          Text(
            '— Jadiger',
            style: AppTypography.bodySm().copyWith(color: AppColors.inkMuted),
          ),
        ],
      ),
    );
  }
}
