import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/app_buttons.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/detail_hero.dart';
import '../../core/widgets/search_widgets.dart';
import '../../core/widgets/text_widgets.dart';
import '../../data/glossary_data.dart';
import '../../models/learning_models.dart';
import '../../services/progress_service.dart';

/// Learning progress dashboard with milestones, stats, achievements and
/// quiz history.
class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final ProgressService progress = context.watch<ProgressService>();
    final int totalTerms = GlossaryData.all.length;
    final double screenWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: <Widget>[
            DetailHero(
              accent: AppColors.goldDark,
              eyebrow: 'Your Learning',
              title: 'Progress & Achievements',
              subtitle:
                  'Every term you read, topic you explore and scenario you solve moves your journey forward.',
              icon: Icons.insights_rounded,
            ),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1080),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    screenWidth >= 700 ? 28 : 20,
                    20,
                    screenWidth >= 700 ? 28 : 20,
                    44,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      // Overview card.
                      FadeSlideIn(
                        child: AppCard(
                          padding: const EdgeInsets.all(18),
                          radius: 24,
                          child: Column(
                            children: <Widget>[
                              Row(
                                children: <Widget>[
                                  AnimatedProgressRing(
                                    progress: progress.progress,
                                    size: 104,
                                    strokeWidth: 9,
                                    center: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: <Widget>[
                                        Text(
                                          '${progress.progressPercent}%',
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 24,
                                            fontWeight: FontWeight.w800,
                                            height: 1.05,
                                            color: palette.textPrimary,
                                          ),
                                        ),
                                        Text(
                                          'complete',
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 9.6,
                                            fontWeight: FontWeight.w500,
                                            color: palette.textMuted,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 18),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text(
                                          'Your learning journey',
                                          style: context.textTheme.titleMedium
                                              ?.copyWith(fontSize: 16),
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          '${progress.completedLearningItems} of ${progress.totalLearningItems} milestones completed. Keep going — consistency beats cramming.',
                                          style: context.textTheme.bodySmall
                                              ?.copyWith(height: 1.6),
                                        ),
                                        const SizedBox(height: 10),
                                        Wrap(
                                          spacing: 7,
                                          runSpacing: 7,
                                          children: <Widget>[
                                            TagPill(
                                              label:
                                                  '${progress.unlockedAchievements} badges',
                                              color: readableAccent(
                                                context,
                                                AppColors.goldDark,
                                              ),
                                              icon: Icons.emoji_events_rounded,
                                              dense: true,
                                            ),
                                            TagPill(
                                              label:
                                                  '${progress.viewedTermCount} terms read',
                                              color: palette.textSecondary,
                                              icon: Icons.menu_book_rounded,
                                              dense: true,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              Divider(color: palette.border, height: 1),
                              const SizedBox(height: 16),
                              _MilestoneRow(
                                label: 'Employee Rights',
                                icon: Icons.verified_user_rounded,
                                color: readableAccent(context, AppColors.goldDark),
                                completed: progress.completedRightsCount,
                                total: progress.totalRights,
                              ),
                              _MilestoneRow(
                                label: 'Employer Responsibilities',
                                icon: Icons.handshake_rounded,
                                color: readableAccent(context, AppColors.plum),
                                completed: progress.completedEmployersCount,
                                total: progress.totalEmployers,
                              ),
                              _MilestoneRow(
                                label: 'Work Agreement Clauses',
                                icon: Icons.description_rounded,
                                color: readableAccent(context, AppColors.royal),
                                completed: progress.completedClausesCount,
                                total: progress.totalClauses,
                              ),
                              _MilestoneRow(
                                label: 'Real-Life Scenarios',
                                icon: Icons.psychology_alt_rounded,
                                color: readableAccent(context, AppColors.teal),
                                completed: progress.completedScenariosCount,
                                total: progress.totalScenarios,
                              ),
                              _MilestoneRow(
                                label: 'Workplace Law Quiz',
                                icon: Icons.quiz_rounded,
                                color: readableAccent(context, AppColors.danger),
                                completed: progress.quizDoneCount,
                                total: 1,
                                last: true,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Stats tiles.
                      const SectionHeader(
                        title: 'At a glance',
                        subtitle: 'A snapshot of everything you have explored.',
                      ),
                      const SizedBox(height: 12),
                      LayoutBuilder(
                        builder: (BuildContext context, BoxConstraints c) {
                          final int columns = c.maxWidth >= 760 ? 4 : 2;
                          const double gap = 11;
                          final double tileWidth =
                              (c.maxWidth - (columns - 1) * gap) / columns;
                          final List<Widget> tiles = <Widget>[
                            _StatCard(
                              icon: Icons.menu_book_rounded,
                              color: readableAccent(context, AppColors.goldDark),
                              value: '${progress.viewedTermCount}',
                              label: 'Terms explored',
                              footnote: 'of $totalTerms in glossary',
                            ),
                            _StatCard(
                              icon: Icons.bookmark_rounded,
                              color: readableAccent(context, AppColors.royal),
                              value: '${progress.savedItemsCount}',
                              label: 'Saved items',
                              footnote: 'terms, rights & clauses',
                            ),
                            _StatCard(
                              icon: Icons.psychology_alt_rounded,
                              color: readableAccent(context, AppColors.teal),
                              value:
                                  '${progress.completedScenariosCount}/${progress.totalScenarios}',
                              label: 'Scenarios solved',
                              footnote: '${((progress.completedScenariosCount / progress.totalScenarios) * 100).round()}% of situations',
                            ),
                            _StatCard(
                              icon: Icons.emoji_events_rounded,
                              color: readableAccent(context, AppColors.warning),
                              value: progress.hasQuizAttempts
                                  ? '${progress.bestQuizPercent}%'
                                  : '—',
                              label: 'Best quiz score',
                              footnote: progress.hasQuizAttempts
                                  ? '${progress.quizAttemptCount} ${progress.quizAttemptCount == 1 ? 'attempt' : 'attempts'} so far'
                                  : 'not attempted yet',
                            ),
                          ];
                          return Wrap(
                            spacing: gap,
                            runSpacing: gap,
                            children: <Widget>[
                              for (final Widget tile in tiles)
                                SizedBox(width: tileWidth, child: tile),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 26),

                      // Achievements.
                      SectionHeader(
                        title: 'Achievements',
                        subtitle:
                            '${progress.unlockedAchievements} of ${progress.achievements.length} unlocked — collect them all.',
                      ),
                      const SizedBox(height: 12),
                      LayoutBuilder(
                        builder: (BuildContext context, BoxConstraints c) {
                          final int columns = c.maxWidth >= 860
                              ? 3
                              : (c.maxWidth >= 560 ? 2 : 1);
                          const double gap = 12;
                          final double cardWidth =
                              (c.maxWidth - (columns - 1) * gap) / columns;
                          final List<Achievement> achievements =
                              progress.achievements;
                          return Wrap(
                            spacing: gap,
                            runSpacing: gap,
                            children: <Widget>[
                              for (final Achievement achievement in achievements)
                                SizedBox(
                                  width: cardWidth,
                                  child: FadeSlideIn(
                                    duration: const Duration(milliseconds: 380),
                                    child: _AchievementCard(
                                      achievement: achievement,
                                    ),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 26),

                      // Quiz history.
                      const SectionHeader(
                        title: 'Quiz history',
                        subtitle: 'Your recent attempts, newest first.',
                      ),
                      const SizedBox(height: 12),
                      if (progress.quizAttempts.isEmpty)
                        AppCard(
                          padding: const EdgeInsets.all(18),
                          radius: 22,
                          child: Row(
                            children: <Widget>[
                              IconTile(
                                icon: Icons.quiz_rounded,
                                color: readableAccent(context, AppColors.goldDark),
                                size: 46,
                                iconSize: 23,
                              ),
                              const SizedBox(width: 13),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      'No quiz attempts yet',
                                      style: context.textTheme.titleSmall
                                          ?.copyWith(fontSize: 14),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      'Take the 20-question quiz to test your knowledge and unlock quiz badges.',
                                      style: context.textTheme.bodySmall
                                          ?.copyWith(height: 1.55),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                      else
                        ...progress.quizAttempts.take(6).map(
                              (attempt) => Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: _AttemptTile(attempt: attempt),
                              ),
                            ),
                      const SizedBox(height: 12),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: PrimaryButton(
                              key: const Key('progress_retake_quiz'),
                              label: progress.hasQuizAttempts
                                  ? 'Retake the quiz'
                                  : 'Take the quiz',
                              icon: Icons.quiz_rounded,
                              onPressed: () => Navigator.of(context)
                                  .pushNamed(AppRoutes.quiz),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 26),
                      Center(
                        child: Text(
                          'Progress is stored only on this device.',
                          style: context.textTheme.bodySmall?.copyWith(
                            fontSize: 11.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MilestoneRow extends StatelessWidget {
  const _MilestoneRow({
    required this.label,
    required this.icon,
    required this.color,
    required this.completed,
    required this.total,
    this.last = false,
  });

  final String label;
  final IconData icon;
  final Color color;
  final int completed;
  final int total;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final double fraction = total == 0 ? 0 : (completed / total).clamp(0.0, 1.0);
    final bool done = total > 0 && completed >= total;
    return Padding(
      padding: EdgeInsets.only(bottom: last ? 0 : 13),
      child: Row(
        children: <Widget>[
          Icon(
            done ? Icons.check_circle_rounded : icon,
            size: 19,
            color: done ? palette.success : color,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        label,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12.2,
                          fontWeight: FontWeight.w600,
                          color: palette.textPrimary,
                        ),
                      ),
                    ),
                    Text(
                      '$completed/$total',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.2,
                        fontWeight: FontWeight.w700,
                        color: done ? palette.success : palette.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: LinearProgressIndicator(
                    value: fraction,
                    minHeight: 5,
                    color: done ? palette.success : color,
                    backgroundColor: color.withValues(alpha: 0.14),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.color,
    required this.value,
    required this.label,
    required this.footnote,
  });

  final IconData icon;
  final Color color;
  final String value;
  final String label;
  final String footnote;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return AppCard(
      padding: const EdgeInsets.all(14),
      radius: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          IconTile(
            icon: icon,
            color: color,
            size: 38,
            iconSize: 19,
            radius: 12,
          ),
          const SizedBox(height: 11),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 21,
              fontWeight: FontWeight.w800,
              height: 1.1,
              color: palette.textPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11.6,
              fontWeight: FontWeight.w600,
              color: palette.textPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            footnote,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10.2,
              color: palette.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _AchievementCard extends StatelessWidget {
  const _AchievementCard({required this.achievement});

  final Achievement achievement;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final bool unlocked = achievement.unlocked;
    final double fraction = achievement.progress;
    final Color accent = unlocked
        ? readableAccent(context, AppColors.goldDark)
        : palette.textMuted;

    return AppCard(
      padding: const EdgeInsets.all(14),
      radius: 20,
      color: unlocked ? palette.surface : palette.surfaceAlt.withValues(alpha: 0.55),
      borderColor: unlocked
          ? palette.gold.withValues(alpha: 0.42)
          : palette.border,
      shadow: unlocked,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: unlocked
                      ? palette.gold.withValues(alpha: context.isDark ? 0.20 : 0.15)
                      : palette.border.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(13),
                ),
                alignment: Alignment.center,
                child: Icon(
                  unlocked ? achievement.icon : Icons.lock_rounded,
                  size: 21,
                  color: unlocked
                      ? readableAccent(context, AppColors.goldDark)
                      : palette.textMuted,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: unlocked
                      ? palette.successSoft
                      : palette.surfaceAlt,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  unlocked ? 'Unlocked' : 'Locked',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 9.6,
                    fontWeight: FontWeight.w700,
                    color: unlocked ? palette.success : palette.textMuted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 11),
          Text(
            achievement.title,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13.8,
              fontWeight: FontWeight.w700,
              color: unlocked ? palette.textPrimary : palette.textSecondary,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            achievement.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.bodySmall?.copyWith(height: 1.5),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: LinearProgressIndicator(
              value: fraction,
              minHeight: 5,
              color: accent,
              backgroundColor: accent.withValues(alpha: 0.16),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            achievement.progressLabel,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10.2,
              fontWeight: FontWeight.w600,
              color: accent,
            ),
          ),
        ],
      ),
    );
  }
}

class _AttemptTile extends StatelessWidget {
  const _AttemptTile({required this.attempt});

  final QuizAttempt attempt;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final int score = attempt.score;
    final int total = attempt.total;
    final int percent = attempt.percent;
    final DateTime completedAt = attempt.completedAt;
    final Color scoreColor = percent >= 75
        ? palette.success
        : (percent >= 50 ? palette.warning : palette.danger);

    return AppCard(
      padding: const EdgeInsets.all(13),
      radius: 18,
      shadow: false,
      child: Row(
        children: <Widget>[
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: scoreColor.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              '$percent%',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.4,
                fontWeight: FontWeight.w800,
                color: scoreColor,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Scored $score out of $total',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13.2,
                    fontWeight: FontWeight.w600,
                    color: palette.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  Formatters.dateTime(completedAt),
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.8,
                    color: palette.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.verified_rounded, size: 19, color: scoreColor),
        ],
      ),
    );
  }
}
