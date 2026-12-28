import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/search_widgets.dart';
import '../../core/widgets/text_widgets.dart';
import '../../data/quiz_data.dart';
import '../../services/progress_service.dart';

/// Learn hub: overall progress plus every structured learning module.
class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key, required this.onNavigateTab});

  /// Switches the MainShell tab (0 Home, 1 Glossary, 2 Learn, 3 Saved, 4 Profile).
  final ValueChanged<int> onNavigateTab;

  @override
  Widget build(BuildContext context) {
    final ProgressService progress = context.watch<ProgressService>();
    final double screenWidth = MediaQuery.sizeOf(context).width;

    final List<_LearnModule> modules = <_LearnModule>[
      _LearnModule(
        id: 'rights',
        title: 'Employee Rights',
        subtitle: 'Six areas of protection every Indian employee should know.',
        icon: Icons.verified_user_rounded,
        accent: AppColors.goldDark,
        completed: progress.completedRightsCount,
        total: progress.totalRights,
        unit: 'topics',
        route: AppRoutes.rights,
      ),
      _LearnModule(
        id: 'employer',
        title: 'Employer Responsibilities',
        subtitle: 'What a fair, compliant employer must do for its people.',
        icon: Icons.handshake_rounded,
        accent: AppColors.plum,
        completed: progress.completedEmployersCount,
        total: progress.totalEmployers,
        unit: 'duties',
        route: AppRoutes.employer,
      ),
      _LearnModule(
        id: 'agreements',
        title: 'Work Agreement Clauses',
        subtitle: 'Decode the twelve clauses in appointment and offer letters.',
        icon: Icons.description_rounded,
        accent: AppColors.royal,
        completed: progress.completedClausesCount,
        total: progress.totalClauses,
        unit: 'clauses',
        route: AppRoutes.agreements,
      ),
      _LearnModule(
        id: 'scenarios',
        title: 'Real-Life Scenarios',
        subtitle: 'Practise how you would respond to tricky workplace moments.',
        icon: Icons.psychology_alt_rounded,
        accent: AppColors.teal,
        completed: progress.completedScenariosCount,
        total: progress.totalScenarios,
        unit: 'situations',
        route: AppRoutes.scenarios,
      ),
      _LearnModule(
        id: 'quiz',
        title: 'Workplace Law Quiz',
        subtitle: 'Twenty questions with instant explanations to test your grip.',
        icon: Icons.quiz_rounded,
        accent: AppColors.danger,
        completed: 0,
        total: quizQuestions.length,
        unit: 'questions',
        bestLabel: progress.hasQuizAttempts
            ? 'Best ${progress.bestQuizPercent}%'
            : 'Not attempted yet',
        done: progress.hasQuizAttempts,
        route: AppRoutes.quiz,
      ),
      _LearnModule(
        id: 'progress',
        title: 'Progress & Achievements',
        subtitle: 'See milestones, quiz history and badges you have unlocked.',
        icon: Icons.emoji_events_rounded,
        accent: AppColors.warning,
        completed: progress.unlockedAchievements,
        total: progress.achievements.length,
        unit: 'badges',
        route: AppRoutes.progress,
      ),
    ];

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(top: 14, bottom: 40),
        child: ResponsiveCenter(
          padding: EdgeInsets.symmetric(horizontal: screenWidth >= 700 ? 28 : 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              FadeSlideIn(
                child: TabPageHeader(
                  title: 'Learn',
                  subtitle:
                      'Short, structured lessons on your rights, duties and agreements.',
                  trailing: IconTile(
                    icon: Icons.school_rounded,
                    color: readableAccent(context, AppColors.royal),
                    size: 48,
                    iconSize: 24,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              FadeSlideIn(
                delay: const Duration(milliseconds: 60),
                child: _ProgressBanner(progress: progress),
              ),
              const SizedBox(height: 26),
              FadeSlideIn(
                delay: const Duration(milliseconds: 110),
                child: const SectionHeader(
                  title: 'Learning modules',
                  subtitle: 'Tap a module to start or continue.',
                ),
              ),
              const SizedBox(height: 14),
              LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  final double width = constraints.maxWidth;
                  final int columns = width >= 900 ? 3 : (width >= 620 ? 2 : 1);
                  const double gap = 14;
                  final double cardWidth =
                      (width - (columns - 1) * gap) / columns;
                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: <Widget>[
                      for (int i = 0; i < modules.length; i++)
                        SizedBox(
                          width: cardWidth,
                          child: FadeSlideIn(
                            delay: Duration(milliseconds: 140 + i * 45),
                            child: _ModuleCard(
                              module: modules[i],
                              onTap: () => Navigator.of(context)
                                  .pushNamed(modules[i].route),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24),
              FadeSlideIn(
                delay: const Duration(milliseconds: 420),
                child: AppCard(
                  padding: const EdgeInsets.all(18),
                  color: context.palette.surfaceAlt.withValues(alpha: 0.7),
                  showBorder: false,
                  shadow: false,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      IconTile(
                        icon: Icons.tips_and_updates_rounded,
                        color: readableAccent(context, AppColors.goldDark),
                        size: 42,
                        iconSize: 21,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'How learning works',
                              style: context.textTheme.titleSmall?.copyWith(
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Open a lesson and it is marked complete automatically. Scenarios count once you choose the right response, and the quiz counts after your first attempt. Everything is saved on this device.',
                              style: context.textTheme.bodySmall?.copyWith(
                                height: 1.6,
                                fontSize: 12.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: Text(
                  'Educational content only  •  Not legal advice',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.5,
                    fontWeight: FontWeight.w500,
                    color: context.palette.textMuted,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LearnModule {
  const _LearnModule({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
    required this.completed,
    required this.total,
    required this.unit,
    required this.route,
    this.bestLabel,
    this.done = false,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;
  final int completed;
  final int total;
  final String unit;
  final String route;
  final String? bestLabel;
  final bool done;

  bool get complete => done || (total > 0 && completed >= total);
  double get fraction => total == 0 ? 0 : (completed / total).clamp(0.0, 1.0);
}

class _ProgressBanner extends StatelessWidget {
  const _ProgressBanner({required this.progress});

  final ProgressService progress;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      showBorder: false,
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: <Color>[Color(0xFF0A1D3F), Color(0xFF173F78)],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: <Widget>[
            Positioned(
              top: -70,
              right: -50,
              child: Container(
                width: 190,
                height: 190,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.gold.withValues(alpha: 0.10),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 16, 18),
              child: Row(
                children: <Widget>[
                  AnimatedProgressRing(
                    progress: progress.progress,
                    size: 86,
                    strokeWidth: 8,
                    color: AppColors.gold,
                    backgroundColor: Colors.white.withValues(alpha: 0.14),
                    center: Text(
                      '${progress.progressPercent}%',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'Your overall progress',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.6,
                            color: AppColors.goldLight.withValues(alpha: 0.95),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${progress.completedLearningItems} of ${progress.totalLearningItems} milestones done',
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                            height: 1.3,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '${progress.unlockedAchievements} of ${progress.achievements.length} achievements unlocked',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.6,
                            fontWeight: FontWeight.w400,
                            color: Colors.white.withValues(alpha: 0.72),
                          ),
                        ),
                        const SizedBox(height: 11),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: PressScale(
                            key: const Key('learn_view_progress'),
                            onTap: () => Navigator.of(context)
                                .pushNamed(AppRoutes.progress),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 13,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(11),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.18),
                                ),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  Text(
                                    'View progress',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 11.8,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Icon(
                                    Icons.arrow_forward_rounded,
                                    size: 15,
                                    color: AppColors.goldLight,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({required this.module, required this.onTap});

  final _LearnModule module;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color accent = readableAccent(context, module.accent);
    final String countLabel = module.bestLabel ??
        '${module.completed} / ${module.total} ${module.unit}';

    return AppCard(
      key: Key('learn_module_${module.id}'),
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      radius: 22,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              IconTile(
                icon: module.icon,
                color: accent,
                size: 48,
                iconSize: 24,
                radius: 15,
              ),
              const Spacer(),
              if (module.complete)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                  decoration: BoxDecoration(
                    color: palette.successSoft,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.check_circle_rounded,
                        size: 13,
                        color: palette.success,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        module.id == 'progress' ? 'Browsing' : 'Complete',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10.2,
                          fontWeight: FontWeight.w700,
                          color: palette.success,
                        ),
                      ),
                    ],
                  ),
                )
              else
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: palette.surfaceAlt,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    size: 17,
                    color: palette.textSecondary,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          Text(module.title, style: context.textTheme.titleMedium),
          const SizedBox(height: 5),
          Text(
            module.subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.bodySmall?.copyWith(height: 1.55),
          ),
          const SizedBox(height: 14),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  countLabel,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: accent,
                  ),
                ),
              ),
              if (module.id != 'quiz' || module.done)
                Text(
                  '${(module.fraction * 100).round()}%',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: palette.textSecondary,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 7),
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: LinearProgressIndicator(
              value: module.fraction,
              minHeight: 6,
              color: accent,
              backgroundColor: accent.withValues(alpha: 0.14),
            ),
          ),
        ],
      ),
    );
  }
}
