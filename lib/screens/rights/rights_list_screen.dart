import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/detail_hero.dart';
import '../../data/rights_data.dart';
import '../../models/learning_models.dart';
import '../../services/progress_service.dart';

/// Employee Rights module list — six topics with completion status.
class RightsListScreen extends StatelessWidget {
  const RightsListScreen({super.key});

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
              accent: AppColors.goldDark,
              eyebrow: 'Learn  •  Employee Rights',
              title: 'Know your rights at work',
              subtitle:
                  'Plain-language guides to the protections Indian employees rely on every day. Open a topic to read its key points, laws and examples.',
              icon: Icons.verified_user_rounded,
              child: _HeroProgressPill(
                completed: progress.completedRightsCount,
                total: progress.totalRights,
                label: 'topics read',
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      for (int i = 0; i < rightsTopics.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 13),
                          child: FadeSlideIn(
                            delay: Duration(milliseconds: 60 + i * 50),
                            child: _TopicCard(
                              topic: rightsTopics[i],
                              index: i,
                              completed:
                                  progress.isRightCompleted(rightsTopics[i].id),
                              onTap: () => Navigator.of(context).pushNamed(
                                AppRoutes.rightsDetail,
                                arguments: rightsTopics[i],
                              ),
                            ),
                          ),
                        ),
                      const SizedBox(height: 8),
                      Center(
                        child: Text(
                          'Based on Indian labour law. Always check your contract and current rules for your state and industry.',
                          textAlign: TextAlign.center,
                          style: context.textTheme.bodySmall?.copyWith(
                            fontSize: 11.2,
                            height: 1.55,
                          ),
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

class _HeroProgressPill extends StatelessWidget {
  const _HeroProgressPill({
    required this.completed,
    required this.total,
    required this.label,
  });

  final int completed;
  final int total;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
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
            '$completed of $total $label',
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11.8,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _TopicCard extends StatelessWidget {
  const _TopicCard({
    required this.topic,
    required this.index,
    required this.completed,
    required this.onTap,
  });

  final RightsTopic topic;
  final int index;
  final bool completed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color accent = readableAccent(context, topic.accent);

    return AppCard(
      key: Key('rights_card_${topic.id}'),
      onTap: onTap,
      padding: const EdgeInsets.all(15),
      radius: 22,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              IconTile(
                icon: topic.icon,
                color: accent,
                size: 52,
                iconSize: 26,
                radius: 16,
              ),
              if (completed)
                Positioned(
                  right: -4,
                  bottom: -4,
                  child: Container(
                    width: 21,
                    height: 21,
                    decoration: BoxDecoration(
                      color: palette.success,
                      shape: BoxShape.circle,
                      border: Border.all(color: palette.surface, width: 2),
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      size: 12,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Text(
                      'TOPIC ${index + 1}',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 9.8,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.1,
                        color: accent,
                      ),
                    ),
                    const Spacer(),
                    if (completed)
                      Text(
                        'Completed',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10.2,
                          fontWeight: FontWeight.w600,
                          color: palette.success,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(topic.title, style: context.textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(
                  topic.tagline,
                  style: context.textTheme.bodySmall?.copyWith(height: 1.5),
                ),
                const SizedBox(height: 10),
                Row(
                  children: <Widget>[
                    TagPill(
                      label: '${topic.keyPoints.length} key points',
                      color: accent,
                      dense: true,
                    ),
                    const SizedBox(width: 7),
                    TagPill(
                      label: '${topic.laws.length} laws',
                      color: palette.textSecondary,
                      dense: true,
                    ),
                    const Spacer(),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 19,
                      color: accent,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
