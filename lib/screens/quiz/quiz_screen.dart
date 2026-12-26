import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_buttons.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/quiz_data.dart';
import '../../models/learning_models.dart';
import '../../services/progress_service.dart';

/// 20-question workplace law quiz with instant feedback and explanations.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  bool _started = false;
  bool _submitting = false;
  int _index = 0;
  late final List<int?> _answers =
      List<int?>.filled(quizQuestions.length, null);

  bool get _inProgress => _started && !_submitting;

  int get _score {
    int score = 0;
    for (int i = 0; i < quizQuestions.length; i++) {
      if (_answers[i] == quizQuestions[i].correctIndex) score++;
    }
    return score;
  }

  void _start() {
    setState(() {
      _started = true;
      _index = 0;
    });
  }

  void _choose(int optionIndex) {
    if (_answers[_index] != null || _submitting) return;
    setState(() => _answers[_index] = optionIndex);
  }

  Future<void> _next() async {
    if (_submitting) return;
    if (_index < quizQuestions.length - 1) {
      setState(() => _index++);
      return;
    }
    setState(() => _submitting = true);
    final int score = _score;
    final DateTime completedAt = DateTime.now();
    await context.read<ProgressService>().recordQuizAttempt(
          score: score,
          total: quizQuestions.length,
        );
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(
      AppRoutes.quizResult,
      arguments: QuizResult(
        score: score,
        total: quizQuestions.length,
        answers: List<int?>.from(_answers),
        completedAt: completedAt,
      ),
    );
  }

  Future<void> _confirmLeave() async {
    final bool? leave = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          icon: const Icon(Icons.quiz_rounded, color: AppColors.gold, size: 30),
          title: const Text('Leave the quiz?'),
          content: const Text(
            'This attempt is still in progress. If you leave now, your answers in this round will not be saved.',
          ),
          actions: <Widget>[
            TextButton(
              key: const Key('quiz_leave_cancel'),
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Keep going'),
            ),
            FilledButton(
              key: const Key('quiz_leave_confirm'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.danger,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Leave quiz'),
            ),
          ],
        );
      },
    );
    if (leave == true && mounted) {
      setState(() => _started = false);
      Navigator.of(context).pop();
    }
  }

  void _handleBack() {
    if (_inProgress) {
      _confirmLeave();
    } else {
      Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;

    return PopScope<Object?>(
      canPop: !_inProgress,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (!didPop && _inProgress) _confirmLeave();
      },
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
                child: Row(
                  children: <Widget>[
                    CircleIconButton(
                      key: const Key('quiz_back'),
                      icon: Icons.arrow_back_rounded,
                      tooltip: _inProgress ? 'Leave quiz' : 'Back',
                      onTap: _handleBack,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'Workplace Law Quiz',
                            style: context.textTheme.titleLarge,
                          ),
                          Text(
                            _started
                                ? 'Question ${_index + 1} of ${quizQuestions.length}'
                                : '${quizQuestions.length} questions  •  instant explanations',
                            style: context.textTheme.bodySmall?.copyWith(
                              fontSize: 11.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (_started)
                      TagPill(
                        label: '${(((quizQuestions.length - (_index + (_answers[_index] != null ? 1 : 0))) * 100) / quizQuestions.length).clamp(0, 100).round()}% left',
                        color: readableAccent(context, AppColors.goldDark),
                        dense: true,
                      ),
                  ],
                ),
              ),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 280),
                  switchInCurve: Curves.easeOut,
                  switchOutCurve: Curves.easeIn,
                  child: _started ? _buildPlay(context) : _buildIntro(context, palette),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIntro(BuildContext context, AppPalette palette) {
    final List<String> topics = <String>{
      for (final QuizQuestion q in quizQuestions) q.topic,
    }.toList(growable: false);

    return SingleChildScrollView(
      key: const ValueKey<String>('quiz_intro'),
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 36),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              AppCard(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                showBorder: false,
                radius: 28,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[Color(0xFF0A1D3F), Color(0xFF173F78)],
                ),
                child: Column(
                  children: <Widget>[
                    Container(
                      width: 78,
                      height: 78,
                      decoration: BoxDecoration(
                        color: AppColors.gold.withValues(alpha: 0.16),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.gold.withValues(alpha: 0.45),
                          width: 1.3,
                        ),
                      ),
                      child: const Icon(
                        Icons.quiz_rounded,
                        size: 38,
                        color: AppColors.goldLight,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'How well do you know\nyour workplace rights?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        height: 1.3,
                        letterSpacing: -0.3,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Answer ${quizQuestions.length} practical questions on salary, leave, contracts, safety and more. Every answer comes with a clear explanation, right or wrong.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.8,
                        height: 1.65,
                        color: Colors.white.withValues(alpha: 0.78),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8,
                      runSpacing: 8,
                      children: const <Widget>[
                        _GlassFact(icon: Icons.help_outline_rounded, label: '20 questions'),
                        _GlassFact(icon: Icons.bolt_rounded, label: 'Instant feedback'),
                        _GlassFact(icon: Icons.timer_outlined, label: 'No time limit'),
                        _GlassFact(icon: Icons.replay_rounded, label: 'Retry anytime'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: <Widget>[
                  Icon(
                    Icons.category_rounded,
                    size: 19,
                    color: readableAccent(context, AppColors.goldDark),
                  ),
                  const SizedBox(width: 8),
                  Text('Topics covered', style: context.textTheme.titleMedium),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: topics
                    .map(
                      (String topic) => TagPill(
                        label: topic,
                        color: palette.textSecondary,
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 20),
              AppCard(
                padding: const EdgeInsets.all(15),
                radius: 18,
                color: palette.surfaceAlt.withValues(alpha: 0.65),
                showBorder: false,
                shadow: false,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Icon(
                      Icons.emoji_events_rounded,
                      size: 20,
                      color: readableAccent(context, AppColors.goldDark),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Your best score is saved on this device, and you can review all 20 answers with explanations after finishing.',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12.2,
                          height: 1.6,
                          color: palette.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              PrimaryButton(
                key: const Key('quiz_start'),
                label: 'Start quiz',
                icon: Icons.play_arrow_rounded,
                onPressed: _start,
              ),
              const SizedBox(height: 14),
              Text(
                'Educational quiz only  •  Not legal advice',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10.5,
                  fontWeight: FontWeight.w500,
                  color: palette.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlay(BuildContext context) {
    final AppPalette palette = context.palette;
    final QuizQuestion question = quizQuestions[_index];
    final int? selected = _answers[_index];
    final bool answered = selected != null;
    final bool correct = answered && selected == question.correctIndex;
    final bool isLast = _index == quizQuestions.length - 1;

    return Column(
      key: ValueKey<String>('quiz_play_$_index'),
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: LinearProgressIndicator(
              value: (_index + (answered ? 1 : 0.35)) / quizQuestions.length,
              minHeight: 7,
              color: palette.gold,
              backgroundColor: palette.border,
            ),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        TagPill(
                          label: question.topic,
                          color: readableAccent(context, AppColors.royal),
                          icon: Icons.sell_rounded,
                          dense: true,
                        ),
                        const Spacer(),
                        Text(
                          'Question ${_index + 1} / ${quizQuestions.length}',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: palette.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 240),
                      switchInCurve: Curves.easeOut,
                      switchOutCurve: Curves.easeIn,
                      child: AppCard(
                        key: ValueKey<String>('quiz_question_$_index'),
                        padding: const EdgeInsets.all(18),
                        radius: 22,
                        child: Text(
                          question.question,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            height: 1.5,
                            letterSpacing: -0.1,
                            color: palette.textPrimary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    for (int i = 0; i < question.options.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _QuizOption(
                          key: Key('quiz_option_$i'),
                          index: i,
                          text: question.options[i],
                          selected: selected == i,
                          answered: answered,
                          isCorrectOption: i == question.correctIndex,
                          onTap: () => _choose(i),
                        ),
                      ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOutCubic,
                      alignment: Alignment.topCenter,
                      child: !answered
                          ? const SizedBox(width: double.infinity)
                          : Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: _QuizFeedback(
                                key: const Key('quiz_feedback'),
                                correct: correct,
                                correctAnswer: question.options[question.correctIndex],
                                explanation: question.explanation,
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          child: !answered
              ? const SizedBox(width: double.infinity)
              : Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: palette.background,
                    border: Border(top: BorderSide(color: palette.border)),
                  ),
                  child: SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 720),
                          child: PrimaryButton(
                            key: const Key('quiz_next'),
                            label: isLast ? 'See my results' : 'Next question',
                            icon: isLast
                                ? Icons.emoji_events_rounded
                                : Icons.arrow_forward_rounded,
                            isLoading: _submitting,
                            onPressed: _submitting ? null : _next,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}

class _GlassFact extends StatelessWidget {
  const _GlassFact({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 14, color: AppColors.goldLight),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuizOption extends StatelessWidget {
  const _QuizOption({
    super.key,
    required this.index,
    required this.text,
    required this.selected,
    required this.answered,
    required this.isCorrectOption,
    required this.onTap,
  });

  final int index;
  final String text;
  final bool selected;
  final bool answered;
  final bool isCorrectOption;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;

    Color border = palette.border;
    Color background = palette.surface;
    Color letterBg = palette.surfaceAlt;
    Color letterFg = palette.textSecondary;
    IconData? trailingIcon;
    Color? trailingColor;
    bool dimmed = false;

    if (answered) {
      if (isCorrectOption) {
        border = palette.success;
        background = palette.successSoft;
        letterBg = palette.success;
        letterFg = Colors.white;
        trailingIcon = Icons.check_circle_rounded;
        trailingColor = palette.success;
      } else if (selected) {
        border = palette.danger;
        background = palette.dangerSoft;
        letterBg = palette.danger;
        letterFg = Colors.white;
        trailingIcon = Icons.cancel_rounded;
        trailingColor = palette.danger;
      } else {
        dimmed = true;
      }
    }

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 220),
      opacity: dimmed ? 0.52 : 1,
      child: PressScale(
        onTap: answered ? null : onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: border,
              width: answered && (isCorrectOption || selected) ? 1.6 : 1.1,
            ),
            boxShadow: <BoxShadow>[
              if (!answered)
                BoxShadow(
                  color: palette.shadow,
                  blurRadius: 16,
                  offset: const Offset(0, 7),
                  spreadRadius: -8,
                ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              AnimatedContainer(
                duration: const Duration(milliseconds: 240),
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: letterBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  String.fromCharCode(65 + index),
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: letterFg,
                  ),
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Text(
                    text,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13.2,
                      fontWeight: FontWeight.w500,
                      height: 1.55,
                      color: palette.textPrimary,
                    ),
                  ),
                ),
              ),
              if (trailingIcon != null) ...<Widget>[
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Icon(trailingIcon, size: 21, color: trailingColor),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _QuizFeedback extends StatelessWidget {
  const _QuizFeedback({
    super.key,
    required this.correct,
    required this.correctAnswer,
    required this.explanation,
  });

  final bool correct;
  final String correctAnswer;
  final String explanation;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color accent = correct ? palette.success : palette.danger;
    final Color soft = correct ? palette.successSoft : palette.dangerSoft;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: soft,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accent.withValues(alpha: 0.32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(
                correct ? Icons.check_circle_rounded : Icons.cancel_rounded,
                size: 21,
                color: accent,
              ),
              const SizedBox(width: 8),
              Text(
                correct ? 'Correct!' : 'Not quite',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: accent,
                ),
              ),
            ],
          ),
          if (!correct) ...<Widget>[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: palette.surface.withValues(alpha: context.isDark ? 0.5 : 0.75),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text.rich(
                TextSpan(
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.6,
                    height: 1.55,
                    color: palette.textPrimary,
                  ),
                  children: <InlineSpan>[
                    const TextSpan(
                      text: 'Correct answer:  ',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    TextSpan(text: correctAnswer),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 10),
          Text(
            explanation,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.8,
              height: 1.65,
              color: palette.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
