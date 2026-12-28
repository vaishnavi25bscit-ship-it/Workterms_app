import 'package:flutter/material.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_buttons.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/search_widgets.dart';
import '../../data/quiz_data.dart';
import '../../models/learning_models.dart';

/// Result summary with score ring, stats, actions and a full answer review.
class QuizResultScreen extends StatelessWidget {
  const QuizResultScreen({super.key, required this.result});

  final QuizResult result;

  _ResultTier _tier() {
    final int percent = result.percent;
    if (percent >= 90) {
      return const _ResultTier(
        title: 'Legal Eagle',
        message:
            'Outstanding! You have a sharp grip on workplace terms, rights and Indian labour law. Keep revisiting the glossary to stay ahead.',
        icon: Icons.workspace_premium_rounded,
      );
    }
    if (percent >= 75) {
      return const _ResultTier(
        title: 'Workplace Champion',
        message:
            'Excellent work! You understand most workplace concepts and how to act on them. Review the missed questions below to reach the top tier.',
        icon: Icons.military_tech_rounded,
      );
    }
    if (percent >= 60) {
      return const _ResultTier(
        title: 'Sharp Mind',
        message:
            'Good job! You have a solid foundation. Revisit the explanations below, explore related glossary terms, and try again to lift your score.',
        icon: Icons.lightbulb_rounded,
      );
    }
    if (percent >= 40) {
      return const _ResultTier(
        title: 'Getting There',
        message:
            'You are building your knowledge. The answer review below and the learning modules on rights, agreements and salary will help you improve quickly.',
        icon: Icons.trending_up_rounded,
      );
    }
    return const _ResultTier(
      title: 'Keep Learning',
      message:
          'Every expert starts here. Read through each explanation below, explore the Learn modules, then come back for another attempt — you have got this.',
      icon: Icons.menu_book_rounded,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final _ResultTier tier = _tier();
    final double percentFraction =
        result.total == 0 ? 0 : result.score / result.total;
    final Color tierColor = result.percent >= 75
        ? const Color(0xFF4CC38A)
        : (result.percent >= 60 ? AppColors.gold : AppColors.goldLight);

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(32),
              ),
              child: Container(
                decoration: const BoxDecoration(gradient: AppColors.splashGradient),
                child: Stack(
                  children: <Widget>[
                    Positioned(
                      top: -80,
                      right: -60,
                      child: Container(
                        width: 220,
                        height: 220,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.gold.withValues(alpha: 0.10),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -90,
                      left: -50,
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.045),
                        ),
                      ),
                    ),
                    SafeArea(
                      bottom: false,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
                        child: Column(
                          children: <Widget>[
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.10),
                                borderRadius: BorderRadius.circular(100),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.14),
                                ),
                              ),
                              child: const Text(
                                'QUIZ COMPLETE',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.3,
                                  color: AppColors.goldLight,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            AnimatedProgressRing(
                              progress: percentFraction,
                              size: 150,
                              strokeWidth: 12,
                              color: tierColor,
                              backgroundColor:
                                  Colors.white.withValues(alpha: 0.12),
                              center: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  Text(
                                    '${result.percent}%',
                                    style: const TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 34,
                                      fontWeight: FontWeight.w800,
                                      height: 1.05,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${result.score} / ${result.total}',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white.withValues(alpha: 0.70),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 18),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Icon(tier.icon, color: AppColors.goldLight, size: 24),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    tier.title,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 23,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: -0.3,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 500),
                              child: Text(
                                tier.message,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12.8,
                                  height: 1.65,
                                  color: Colors.white.withValues(alpha: 0.80),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 48),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: _StatTile(
                              label: 'Correct',
                              value: '${result.score}',
                              icon: Icons.check_circle_rounded,
                              color: palette.success,
                              background: palette.successSoft,
                            ),
                          ),
                          const SizedBox(width: 11),
                          Expanded(
                            child: _StatTile(
                              label: 'Incorrect',
                              value: '${result.incorrect}',
                              icon: Icons.cancel_rounded,
                              color: palette.danger,
                              background: palette.dangerSoft,
                            ),
                          ),
                          const SizedBox(width: 11),
                          Expanded(
                            child: _StatTile(
                              label: 'Accuracy',
                              value: '${result.percent}%',
                              icon: Icons.track_changes_rounded,
                              color: readableAccent(context, AppColors.goldDark),
                              background: palette.goldSoft,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      PrimaryButton(
                        key: const Key('quiz_retry'),
                        label: 'Try again',
                        icon: Icons.replay_rounded,
                        onPressed: () => Navigator.of(context)
                            .pushReplacementNamed(AppRoutes.quiz),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: SecondaryButton(
                              key: const Key('quiz_back_to_learn'),
                              label: 'Back to Learn',
                              icon: Icons.school_rounded,
                              onPressed: () => Navigator.of(context)
                                  .popUntil((Route<dynamic> r) => r.isFirst),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: SecondaryButton(
                              key: const Key('quiz_view_progress'),
                              label: 'Progress',
                              icon: Icons.insights_rounded,
                              onPressed: () => Navigator.of(context)
                                  .pushNamedAndRemoveUntil(
                                AppRoutes.progress,
                                (Route<dynamic> r) => r.isFirst,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      Row(
                        children: <Widget>[
                          Icon(
                            Icons.fact_check_rounded,
                            size: 21,
                            color: readableAccent(context, AppColors.goldDark),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Review all answers',
                              style: context.textTheme.titleLarge,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Updated ${_formatDateTime(result.completedAt)}',
                        style: context.textTheme.bodySmall?.copyWith(
                          fontSize: 11.6,
                        ),
                      ),
                      const SizedBox(height: 14),
                      for (int i = 0; i < quizQuestions.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _ReviewCard(
                            index: i,
                            question: quizQuestions[i],
                            selectedIndex: i < result.answers.length
                                ? result.answers[i]
                                : null,
                          ),
                        ),
                      const SizedBox(height: 10),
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
            ),
          ),
        ],
      ),
    );
  }
}

String _formatDateTime(DateTime d) {
  const List<String> months = <String>[
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  final int hour12 = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final String minute = d.minute.toString().padLeft(2, '0');
  final String ampm = d.hour >= 12 ? 'PM' : 'AM';
  return '${d.day} ${months[d.month - 1]} ${d.year}, $hour12:$minute $ampm';
}

class _ResultTier {
  const _ResultTier({
    required this.title,
    required this.message,
    required this.icon,
  });

  final String title;
  final String message;
  final IconData icon;
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.background,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: <Widget>[
          Icon(icon, size: 20, color: color),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 19,
              fontWeight: FontWeight.w800,
              height: 1.1,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10.8,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({
    required this.index,
    required this.question,
    required this.selectedIndex,
  });

  final int index;
  final QuizQuestion question;
  final int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final bool correct = selectedIndex == question.correctIndex;
    final Color accent = correct ? palette.success : palette.danger;
    final String selectedText = selectedIndex != null &&
            selectedIndex! >= 0 &&
            selectedIndex! < question.options.length
        ? question.options[selectedIndex!]
        : 'Not answered';

    return AppCard(
      padding: const EdgeInsets.all(16),
      radius: 22,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: context.isDark ? 0.22 : 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: TagPill(
                  label: question.topic,
                  color: palette.textSecondary,
                  dense: true,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                correct ? Icons.check_circle_rounded : Icons.cancel_rounded,
                size: 20,
                color: accent,
              ),
              const SizedBox(width: 5),
              Text(
                correct ? 'Correct' : 'Incorrect',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.6,
                  fontWeight: FontWeight.w700,
                  color: accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 11),
          Text(
            question.question,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13.8,
              fontWeight: FontWeight.w600,
              height: 1.55,
              color: palette.textPrimary,
            ),
          ),
          const SizedBox(height: 11),
          _AnswerRow(
            label: 'Your answer',
            text: selectedText,
            color: correct ? palette.success : palette.danger,
            icon: correct ? Icons.check_circle_outline_rounded : Icons.cancel_outlined,
          ),
          if (!correct) ...<Widget>[
            const SizedBox(height: 7),
            _AnswerRow(
              label: 'Correct answer',
              text: question.options[question.correctIndex],
              color: palette.success,
              icon: Icons.check_circle_outline_rounded,
            ),
          ],
          const SizedBox(height: 11),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: palette.surfaceAlt.withValues(alpha: context.isDark ? 0.6 : 0.7),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Text(
              question.explanation,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.2,
                height: 1.62,
                color: palette.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AnswerRow extends StatelessWidget {
  const _AnswerRow({
    required this.label,
    required this.text,
    required this.color,
    required this.icon,
  });

  final String label;
  final String text;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Icon(icon, size: 16, color: color),
        ),
        const SizedBox(width: 7),
        Expanded(
          child: Text.rich(
            TextSpan(
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.3,
                height: 1.5,
                color: palette.textSecondary,
              ),
              children: <InlineSpan>[
                TextSpan(
                  text: '$label: ',
                  style: TextStyle(fontWeight: FontWeight.w700, color: color),
                ),
                TextSpan(
                  text: text,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: palette.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
