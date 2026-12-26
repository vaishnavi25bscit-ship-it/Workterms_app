import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/detail_hero.dart';
import '../../data/scenario_data.dart';
import '../../models/learning_models.dart';
import '../../services/progress_service.dart';

/// Real-Life Scenarios — twelve interactive workplace situations.
class ScenariosListScreen extends StatelessWidget {
  const ScenariosListScreen({super.key});

  Color _difficultyColor(BuildContext context, String difficulty) {
    final AppPalette palette = context.palette;
    switch (difficulty) {
      case 'Easy':
        return palette.success;
      case 'Hard':
        return palette.danger;
      default:
        return palette.warning;
    }
  }

  @override
  Widget build(BuildContext context) {
    final ProgressService progress = context.watch<ProgressService>();
    final double screenWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: DetailHero(
              accent: AppColors.teal,
              eyebrow: 'Learn  •  Real-Life Scenarios',
              title: 'What would you do?',
              subtitle:
                  'Step into twelve realistic workplace moments. Choose the response you think is best and get instant, practical feedback.',
              icon: Icons.psychology_alt_rounded,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(100),
                  border:
                      Border.all(color: Colors.white.withValues(alpha: 0.18)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    const Icon(
                      Icons.check_circle_rounded,
                      size: 15,
                      color: AppColors.goldLight,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${progress.completedScenariosCount} of ${progress.totalScenarios} scenarios solved',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.8,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                screenWidth >= 700 ? 28 : 20,
                22,
                screenWidth >= 700 ? 28 : 20,
                42,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1080),
                  child: LayoutBuilder(
                    builder: (BuildContext context, BoxConstraints c) {
                      final int columns = c.maxWidth >= 840 ? 2 : 1;
                      const double gap = 13;
                      final double cardWidth =
                          (c.maxWidth - (columns - 1) * gap) / columns;
                      return Column(
                        children: <Widget>[
                          Wrap(
                            spacing: gap,
                            runSpacing: gap,
                            children: <Widget>[
                              for (int i = 0; i < workplaceScenarios.length; i++)
                                SizedBox(
                                  width: cardWidth,
                                  child: FadeSlideIn(
                                    delay: Duration(milliseconds: 50 + i * 35),
                                    child: _ScenarioCard(
                                      scenario: workplaceScenarios[i],
                                      completed: progress.isScenarioCompleted(
                                        workplaceScenarios[i].id,
                                      ),
                                      difficultyColor: _difficultyColor(
                                        context,
                                        workplaceScenarios[i].difficulty,
                                      ),
                                      onTap: () => Navigator.of(context)
                                          .pushNamed(
                                        AppRoutes.scenarioDetail,
                                        arguments: workplaceScenarios[i],
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          Text(
                            'There is no score here — each scenario is a safe place to practise judgment. You can retry any situation as often as you like.',
                            textAlign: TextAlign.center,
                            style: context.textTheme.bodySmall?.copyWith(
                              fontSize: 11.5,
                              height: 1.55,
                            ),
                          ),
                        ],
                      );
                    },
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

class _ScenarioCard extends StatelessWidget {
  const _ScenarioCard({
    required this.scenario,
    required this.completed,
    required this.difficultyColor,
    required this.onTap,
  });

  final WorkScenario scenario;
  final bool completed;
  final Color difficultyColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color accent = readableAccent(context, scenario.accent);

    return AppCard(
      key: Key('scenario_card_${scenario.id}'),
      onTap: onTap,
      padding: const EdgeInsets.all(15),
      radius: 22,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              IconTile(
                icon: scenario.icon,
                color: accent,
                size: 46,
                iconSize: 23,
                radius: 14,
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      scenario.category.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 9.6,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.9,
                        color: accent,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      scenario.title,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (completed)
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
                        'Solved',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: palette.success,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 11),
          Text(
            scenario.situation,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.bodySmall?.copyWith(height: 1.55),
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              TagPill(
                label: scenario.difficulty,
                color: difficultyColor,
                dense: true,
              ),
              const Spacer(),
              Text(
                'Respond to this',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.6,
                  fontWeight: FontWeight.w600,
                  color: accent,
                ),
              ),
              const SizedBox(width: 4),
              Icon(Icons.arrow_forward_rounded, size: 17, color: accent),
            ],
          ),
        ],
      ),
    );
  }
}
