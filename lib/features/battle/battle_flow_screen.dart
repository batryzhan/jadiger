import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../app/widgets/widgets.dart';
import '../../data/mock_data.dart';
import '../../data/models.dart';

/// Мок-флоу баттла: вопрос → запись голоса → результат.
///
/// Реальные интеграции (Alem STT, LLM, реалтайм-матчмейкинг) — следующий этап.
/// Сейчас: UI-плейсхолдер записи голоса + мок-оценки LLM + гео-карта.
class BattleFlowScreen extends StatefulWidget {
  const BattleFlowScreen({super.key});

  @override
  State<BattleFlowScreen> createState() => _BattleFlowScreenState();
}

class _BattleFlowScreenState extends State<BattleFlowScreen> {
  final _pageController = PageController();
  int _step = 0;
  late final BattleQuestion _question;

  @override
  void initState() {
    super.initState();
    // Случайный вопрос для мок-флоу.
    _question =
        MockData.battleQuestions[_step.hashCode % MockData.battleQuestions.length];
  }

  void _next() {
    if (_step < 2) {
      setState(() => _step++);
      _pageController.nextPage(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
  }

  void _restart() {
    setState(() => _step = 0);
    _pageController.animateToPage(
      0,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return JadigerScaffold(
      title: 'Баттл',
      actions: [
        IconButton(
          onPressed: () => context.go('/battle'),
          icon: const Icon(Icons.close),
        ),
      ],
      body: Column(
        children: [
          _StepIndicator(step: _step),
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _QuestionView(question: _question, onAnswer: _next),
                _RecordView(onDone: _next),
                _ResultView(question: _question, onRestart: _restart),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StepIndicator extends StatelessWidget {
  const _StepIndicator({required this.step});
  final int step;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
      child: Row(
        children: [
          for (int i = 0; i < 3; i++) ...[
            StatusDot(complete: i <= step, size: 20),
            if (i < 2) ...[
              const SizedBox(width: 6),
              Expanded(
                child: Container(
                  height: 1,
                  color: i < step ? AppColors.gold : AppColors.hairline,
                ),
              ),
              const SizedBox(width: 6),
            ],
          ],
        ],
      ),
    );
  }
}

class _QuestionView extends StatelessWidget {
  const _QuestionView({required this.question, required this.onAnswer});
  final BattleQuestion question;
  final VoidCallback onAnswer;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
      children: [
        Text(
          question.category.kkLabel.toUpperCase(),
          style: AppTypography.label().copyWith(color: AppColors.gold),
        ),
        const SizedBox(height: 12),
        Text(
          question.question,
          style: AppTypography.displayLg().copyWith(color: AppColors.ink),
        ),
        const SizedBox(height: 20),
        JadigerCard(
          style: JadigerCardStyle.parchment,
          padding: const EdgeInsets.all(20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.lightbulb_outline,
                  size: 18, color: AppColors.gold),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  question.hint,
                  style: AppTypography.bodySm().copyWith(color: AppColors.ink),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        Text(
          'Жауап дайын болса, дауыспен жауап бер.',
          style: AppTypography.body().copyWith(color: AppColors.inkMuted),
        ),
        const SizedBox(height: 16),
        JadigerButton(
          label: 'Жауап беруге дайын',
          style: JadigerButtonStyle.primary,
          icon: Icons.arrow_forward_rounded,
          expanded: true,
          onPressed: onAnswer,
        ),
      ],
    );
  }
}

class _RecordView extends StatefulWidget {
  const _RecordView({required this.onDone});
  final VoidCallback onDone;

  @override
  State<_RecordView> createState() => _RecordViewState();
}

class _RecordViewState extends State<_RecordView> {
  bool _recording = false;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _recording ? 'Жауап беру...' : 'Дауыспен жауап бер',
              style: AppTypography.h1().copyWith(color: AppColors.ink),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              _recording
                  ? 'ЖИ сөздеріңді тыңдап жатыр. Сөйлеуді жалғастыр.'
                  : 'Микрофонды басып, сұраққа толық жауап айт.',
              style:
                  AppTypography.bodySm().copyWith(color: AppColors.inkMuted),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            GestureDetector(
              onTap: () {
                setState(() => _recording = !_recording);
                if (_recording) {
                  // Имитация записи — через 2.5с «обработка» STT.
                  Future.delayed(const Duration(milliseconds: 2500), () {
                    if (mounted) widget.onDone();
                  });
                }
              },
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: _recording ? AppColors.goldTint16 : AppColors.ink,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _recording ? Icons.stop_rounded : Icons.mic_none_rounded,
                  size: 48,
                  color: _recording ? AppColors.gold : AppColors.canvas,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              '⚠️ Демо-режим: нағыз STT келесі кезеңде қосылады.',
              style: AppTypography.caption().copyWith(color: AppColors.inkMuted),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultView extends StatelessWidget {
  const _ResultView({required this.question, required this.onRestart});
  final BattleQuestion question;
  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    // Мок-оценки LLM.
    const myScore = 82;
    const rivalScore = 71;
    final won = myScore >= rivalScore;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
      children: [
        JadigerCard(
          style: JadigerCardStyle.darkFeature,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                won ? 'ЖЕҢІС!' : 'ЖЕҢІЛІС',
                style: AppTypography.displayLg()
                    .copyWith(color: AppColors.gold),
              ),
              const SizedBox(height: 8),
              Text(
                won
                    ? 'Құттықтаймыз — бұл сұрақта сен алда болдың.'
                    : 'Келесі жолы сен жеңесің. Тарихты оқуды жалғастыр.',
                style: AppTypography.bodySm()
                    .copyWith(color: AppColors.parchment),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        SectionHeader(eyebrow: 'LLM бағалауы', title: 'Ұпай'),
        const SizedBox(height: 12),
        const _ScoreRow(label: 'Сен', score: myScore, isMe: true),
        const SizedBox(height: 8),
        const _ScoreRow(label: 'Қарсылас', score: rivalScore),
        const SizedBox(height: 24),
        SectionHeader(eyebrow: 'Критерийлер', title: 'Ескерілген фактілер'),
        const SizedBox(height: 8),
        for (final fact in question.keyFacts) ...[
          _FactRow(fact: fact),
          const SizedBox(height: 6),
        ],
        if (question.geo != null) ...[
          const SizedBox(height: 24),
          GeoContextCard(
            point: GeoPointVM(
              name: question.geo!.name,
              position: question.geo!.position,
              description: question.geo!.description,
            ),
          ),
        ],
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: JadigerButton(
                label: 'Тағы бір рет',
                style: JadigerButtonStyle.secondary,
                expanded: true,
                onPressed: onRestart,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: JadigerButton(
                label: 'Рейтинг',
                style: JadigerButtonStyle.primary,
                expanded: true,
                onPressed: () => context.go('/leaderboard'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ScoreRow extends StatelessWidget {
  const _ScoreRow({required this.label, required this.score, this.isMe = false});
  final String label;
  final int score;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: AppTypography.body()
                .copyWith(color: isMe ? AppColors.ink : AppColors.inkMuted),
          ),
        ),
        Expanded(
          flex: 5,
          child: JadigerProgressBar(value: score / 100),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 48,
          child: Text(
            '$score',
            textAlign: TextAlign.right,
            style: AppTypography.statDisplay().copyWith(
              color: isMe ? AppColors.gold : AppColors.inkMuted,
              fontSize: 20,
            ),
          ),
        ),
      ],
    );
  }
}

class _FactRow extends StatelessWidget {
  const _FactRow({required this.fact});
  final String fact;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.check_circle, size: 16, color: AppColors.success),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            fact,
            style: AppTypography.bodySm().copyWith(color: AppColors.ink),
          ),
        ),
      ],
    );
  }
}
