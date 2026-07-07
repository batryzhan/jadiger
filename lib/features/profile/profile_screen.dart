import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../app/widgets/widgets.dart';
import '../../data/mock_data.dart';

/// Профиль (Profile) — пользователь + статистика + roadmap.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return JadigerScaffold(
      title: 'Профиль',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
        children: [
          const _ProfileHeader(),
          const SizedBox(height: 24),
          SectionHeader(eyebrow: 'Статистика', title: 'Көрсеткіштер'),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(child: _StatTile(label: 'Жеңістер', value: '12')),
              SizedBox(width: 12),
              Expanded(child: _StatTile(label: 'Ранг', value: '#12')),
              SizedBox(width: 12),
              Expanded(
                child: _StatTile(label: 'Дәлдік', value: '71%'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SectionHeader(
            eyebrow: 'Прогресс',
            title: 'Тарихты оқу',
            trailing: Text(
              '${(0.4 * 100).round()}%',
              style: AppTypography.statDisplay().copyWith(
                color: AppColors.gold,
                fontSize: 18,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const JadigerProgressBar(value: 0.4),
          const SizedBox(height: 32),
          const _Roadmap(),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 32,
          backgroundColor: AppColors.ink,
          child: const Text(
            'С',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: AppColors.canvas,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Қош келдің!',
                style: AppTypography.h3().copyWith(color: AppColors.ink),
              ),
              const SizedBox(height: 4),
              Text(
                'Алтын Орда тарихын зерттеуші',
                style: AppTypography.bodySm()
                    .copyWith(color: AppColors.inkMuted),
              ),
            ],
          ),
        ),
        GoldBadge(label: '${MockData.currentUser.score} ұпай'),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return JadigerCard(
      style: JadigerCardStyle.parchment,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: AppTypography.statDisplay().copyWith(color: AppColors.ink),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTypography.caption().copyWith(color: AppColors.inkMuted),
          ),
        ],
      ),
    );
  }
}

class _Roadmap extends StatelessWidget {
  const _Roadmap();

  @override
  Widget build(BuildContext context) {
    final items = <(String, bool)>[
      ('Микро-learning контент модулі', true),
      ('Jadiger Battle негізгі механикасы', true),
      ('Alem STT интеграциясы', false),
      ('LLM бағалау жүйесі', false),
      ('Graph дерекқор моделі', false),
      ('Leaderboard жүйесі', true),
      ('Leaflet карталық визуализациясы', true),
      ('3D графтық визуализация', false),
      ('Басқа дәуірлерге кеңейту', false),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(eyebrow: 'Жол картасы', title: 'Жоба дамуы'),
        const SizedBox(height: 12),
        for (final (title, done) in items) ...[
          _RoadmapRow(title: title, done: done),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _RoadmapRow extends StatelessWidget {
  const _RoadmapRow({required this.title, required this.done});
  final String title;
  final bool done;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StatusDot(complete: done, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: AppTypography.body().copyWith(
              color: done ? AppColors.ink : AppColors.inkMuted,
              decoration: done ? null : TextDecoration.none,
            ),
          ),
        ),
      ],
    );
  }
}
