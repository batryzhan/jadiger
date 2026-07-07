import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../app/widgets/widgets.dart';
import '../../data/mock_data.dart';
import '../../data/models.dart';

/// Рейтинг (Leaderboard).
///
/// Топ-3 (podium, dark-card для #1) + ранжированный список с очками.
class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final top3 = MockData.leaderboard.take(3).toList();
    final rest = MockData.leaderboard.skip(3).toList();

    return JadigerScaffold(
      title: 'Рейтинг',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
        children: [
          Text(
            'Алтын Орда тарихындағы үздіктер',
            style: AppTypography.lead().copyWith(color: AppColors.ink),
          ),
          const SizedBox(height: 24),
          _Podium(top3: top3),
          const SizedBox(height: 24),
          SectionHeader(
            eyebrow: 'Барлық қатысушылар',
            title: 'Толық тізім',
          ),
          const SizedBox(height: 12),
          for (final e in rest) ...[
            _ListRow(entry: e),
            const SizedBox(height: 8),
          ],
          const SizedBox(height: 16),
          // Текущий пользователь — закреплён внизу.
          _CurrentUserBar(entry: MockData.currentUser),
        ],
      ),
    );
  }
}

class _Podium extends StatelessWidget {
  const _Podium({required this.top3});
  final List<LeaderboardEntry> top3;

  @override
  Widget build(BuildContext context) {
    // Подиум: #2 | #1 | #3 — #1 выделен (dark-feature).
    final first = top3.firstWhere((e) => e.rank == 1);
    final second = top3.firstWhere((e) => e.rank == 2);
    final third = top3.firstWhere((e) => e.rank == 3);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: _PodiumColumn(entry: second, height: 110),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _PodiumColumn(entry: first, height: 150, isWinner: true),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _PodiumColumn(entry: third, height: 90),
        ),
      ],
    );
  }
}

class _PodiumColumn extends StatelessWidget {
  const _PodiumColumn({
    required this.entry,
    required this.height,
    this.isWinner = false,
  });
  final LeaderboardEntry entry;
  final double height;
  final bool isWinner;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: isWinner ? 24 : 18,
          backgroundColor: isWinner ? AppColors.gold : AppColors.parchment,
          child: Text(
            entry.name.substring(0, 1),
            style: AppTypography.h3().copyWith(
              color: isWinner ? AppColors.canvas : AppColors.ink,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          entry.name,
          style: AppTypography.bodySm().copyWith(color: AppColors.ink),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          '${entry.score}',
          style: AppTypography.statDisplay().copyWith(
            color: isWinner ? AppColors.gold : AppColors.ink,
            fontSize: isWinner ? 24 : 18,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: height,
          decoration: BoxDecoration(
            color: isWinner ? AppColors.ink : AppColors.parchment,
            borderRadius: BorderRadius.circular(isWinner ? 20 : 14),
            border: isWinner
                ? Border.all(color: AppColors.gold, width: 1)
                : null,
          ),
          alignment: Alignment.topCenter,
          padding: const EdgeInsets.only(top: 10),
          child: Text(
            '#${entry.rank}',
            style: AppTypography.h3().copyWith(
              color: isWinner ? AppColors.gold : AppColors.inkMuted,
            ),
          ),
        ),
      ],
    );
  }
}

class _ListRow extends StatelessWidget {
  const _ListRow({required this.entry});
  final LeaderboardEntry entry;

  @override
  Widget build(BuildContext context) {
    return JadigerCard(
      style: JadigerCardStyle.surface,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          SizedBox(
            width: 28,
            child: Text(
              '${entry.rank}',
              style:
                  AppTypography.body().copyWith(color: AppColors.inkMuted),
            ),
          ),
          CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.parchment,
            child: Text(
              entry.name.substring(0, 1),
              style: AppTypography.bodySm().copyWith(color: AppColors.ink),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.name,
                  style: AppTypography.body().copyWith(color: AppColors.ink),
                ),
                Text(
                  '${entry.battles} баттл · ${(entry.accuracy * 100).round()}% дәлдік',
                  style: AppTypography.caption()
                      .copyWith(color: AppColors.inkMuted),
                ),
              ],
            ),
          ),
          Text(
            '${entry.score}',
            style: AppTypography.statDisplay().copyWith(
              color: AppColors.ink,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}

class _CurrentUserBar extends StatelessWidget {
  const _CurrentUserBar({required this.entry});
  final LeaderboardEntry entry;

  @override
  Widget build(BuildContext context) {
    return JadigerCard(
      style: JadigerCardStyle.darkFeature,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          SizedBox(
            width: 28,
            child: Text(
              '#${entry.rank}',
              style: AppTypography.body()
                  .copyWith(color: AppColors.gold),
            ),
          ),
          CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.gold,
            child: Text(
              'С',
              style: AppTypography.bodySm().copyWith(color: AppColors.canvas),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.name,
                  style: AppTypography.body().copyWith(color: AppColors.canvas),
                ),
                Text(
                  '${entry.battles} баттл · ${(entry.accuracy * 100).round()}% дәлдік',
                  style: AppTypography.caption()
                      .copyWith(color: AppColors.parchment),
                ),
              ],
            ),
          ),
          Text(
            '${entry.score}',
            style: AppTypography.statDisplay().copyWith(
              color: AppColors.gold,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}
