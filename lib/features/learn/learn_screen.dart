import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../app/widgets/widgets.dart';
import '../../data/mock_data.dart';
import '../../data/models.dart';
import 'learn_detail_screen.dart';

/// Тарих (Learn) — микро-learning контент.
///
/// Фильтр-чипы по категориям (Кезеңдер/Хандар/Шайқастар/Мәдениет) +
/// список карточек. Тап по карточке → экран деталей.
class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  LearnCategory? _selected;

  @override
  Widget build(BuildContext context) {
    final items = _selected == null
        ? MockData.allLearn
        : MockData.allLearn.where((i) => i.category == _selected).toList();

    return JadigerScaffold(
      title: 'Тарих',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
        children: [
          Text(
            'Алтын Орда тарихын микро-learning форматында меңгер.',
            style: AppTypography.lead().copyWith(color: AppColors.ink),
          ),
          const SizedBox(height: 24),
          _FilterRow(
            selected: _selected,
            onChanged: (c) => setState(() => _selected = c),
          ),
          const SizedBox(height: 24),
          for (final item in items) ...[
            _LearnCard(item: item),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class _FilterRow extends StatelessWidget {
  const _FilterRow({required this.selected, required this.onChanged});
  final LearnCategory? selected;
  final ValueChanged<LearnCategory?> onChanged;

  @override
  Widget build(BuildContext context) {
    final chips = <Widget>[
      TagOutline(
        label: 'Барлығы',
        selected: selected == null,
        onTap: () => onChanged(null),
      ),
      ...LearnCategory.values.map(
        (c) => TagOutline(
          label: c.kkLabel,
          selected: selected == c,
          onTap: () => onChanged(c),
        ),
      ),
    ];
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: chips.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, i) => chips[i],
      ),
    );
  }
}

class _LearnCard extends StatelessWidget {
  const _LearnCard({required this.item});
  final LearnItem item;

  @override
  Widget build(BuildContext context) {
    final meta = _meta(item);
    return JadigerCard(
      style: JadigerCardStyle.surface,
      onTap: () => context.push(LearnDetailScreen.route(item.id)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      item.category.kkLabel.toUpperCase(),
                      style: AppTypography.label()
                          .copyWith(color: AppColors.gold),
                    ),
                    if (meta != null) ...[
                      const SizedBox(width: 8),
                      Text(
                        meta,
                        style: AppTypography.caption()
                            .copyWith(color: AppColors.inkMuted),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  item.title,
                  style: AppTypography.h3().copyWith(color: AppColors.ink),
                ),
                const SizedBox(height: 6),
                Text(
                  item.summary,
                  style:
                      AppTypography.bodySm().copyWith(color: AppColors.inkMuted),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.inkMuted,
          ),
        ],
      ),
    );
  }

  String? _meta(LearnItem item) {
    return switch (item) {
      Period p => p.years,
      Khan k => k.reign,
      Battle b => b.year,
      CultureItem _ => null,
      _ => null,
    };
  }
}
