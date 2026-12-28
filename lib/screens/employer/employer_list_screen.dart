import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/detail_hero.dart';
import '../../data/employer_data.dart';
import '../../models/learning_models.dart';
import '../../services/progress_service.dart';

/// Employer Responsibilities module list — six duty areas.
class EmployerListScreen extends StatelessWidget {
  const EmployerListScreen({super.key});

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
              accent: AppColors.plum,
              eyebrow: 'Learn  •  Employer Responsibilities',
              title: 'What a fair employer owes you',
              subtitle:
                  'Good employers do more than pay salary. Explore the duties Indian law and good practice place on employers — and what to expect from yours.',
              icon: Icons.handshake_rounded,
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
                      '${progress.completedEmployersCount} of ${progress.totalEmployers} duties explored',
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
                      final int columns = c.maxWidth >= 780 ? 2 : 1;
                      const double gap = 13;
                      final double cardWidth =
                          (c.maxWidth - (columns - 1) * gap) / columns;
                      return Wrap(
                        spacing: gap,
                        runSpacing: gap,
                        children: <Widget>[
                          for (int i = 0; i < employerResponsibilities.length; i++)
                            SizedBox(
                              width: cardWidth,
                              child: FadeSlideIn(
                                delay: Duration(milliseconds: 60 + i * 45),
                                child: _DutyCard(
                                  duty: employerResponsibilities[i],
                                  index: i,
                                  completed: progress.isEmployerCompleted(
                                    employerResponsibilities[i].id,
                                  ),
                                  onTap: () => Navigator.of(context).pushNamed(
                                    AppRoutes.employerDetail,
                                    arguments: employerResponsibilities[i],
                                  ),
                                ),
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

class _DutyCard extends StatelessWidget {
  const _DutyCard({
    required this.duty,
    required this.index,
    required this.completed,
    required this.onTap,
  });

  final EmployerResponsibility duty;
  final int index;
  final bool completed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color accent = readableAccent(context, duty.accent);

    return AppCard(
      key: Key('employer_card_${duty.id}'),
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      radius: 22,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  IconTile(
                    icon: duty.icon,
                    color: accent,
                    size: 50,
                    iconSize: 25,
                    radius: 15,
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
              const Spacer(),
              Text(
                'DUTY ${index + 1}',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 9.8,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.1,
                  color: accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 13),
          Text(duty.title, style: context.textTheme.titleMedium),
          const SizedBox(height: 5),
          Text(
            duty.tagline,
            style: context.textTheme.bodySmall?.copyWith(height: 1.55),
          ),
          const SizedBox(height: 13),
          Row(
            children: <Widget>[
              TagPill(
                label: '${duty.obligations.length} duties',
                color: accent,
                dense: true,
              ),
              const SizedBox(width: 7),
              TagPill(
                label: '${duty.laws.length} laws',
                color: palette.textSecondary,
                dense: true,
              ),
              const Spacer(),
              Icon(Icons.arrow_forward_rounded, size: 19, color: accent),
            ],
          ),
        ],
      ),
    );
  }
}
