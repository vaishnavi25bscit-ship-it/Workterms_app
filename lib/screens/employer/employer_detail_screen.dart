import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/bookmark_button.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/detail_hero.dart';
import '../../data/glossary_data.dart';
import '../../models/glossary_term.dart';
import '../../models/learning_models.dart';
import '../../services/bookmark_service.dart';
import '../../services/progress_service.dart';

/// Detail page for one employer responsibility area.
class EmployerDetailScreen extends StatefulWidget {
  const EmployerDetailScreen({super.key, required this.duty});

  final EmployerResponsibility duty;

  @override
  State<EmployerDetailScreen> createState() => _EmployerDetailScreenState();
}

class _EmployerDetailScreenState extends State<EmployerDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final ProgressService progress = context.read<ProgressService>();
      if (!progress.isEmployerCompleted(widget.duty.id)) {
        progress.markEmployerCompleted(widget.duty.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final EmployerResponsibility duty = widget.duty;
    final Color accent = readableAccent(context, duty.accent);
    final bool completed =
        context.watch<ProgressService>().isEmployerCompleted(duty.id);
    final List<GlossaryTerm> related = duty.relatedTermIds
        .map(GlossaryData.byId)
        .whereType<GlossaryTerm>()
        .toList(growable: false);

    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: <Widget>[
            DetailHero(
              accent: duty.accent,
              eyebrow: 'Employer Responsibility',
              title: duty.title,
              subtitle: duty.tagline,
              icon: duty.icon,
              trailing: BookmarkButton(
                key: const Key('bookmark_toggle'),
                type: BookmarkType.right,
                id: duty.id,
                onDark: true,
                size: 44,
              ),
            ),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 11,
                        ),
                        decoration: BoxDecoration(
                          color: palette.successSoft,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: palette.success.withValues(alpha: 0.25),
                          ),
                        ),
                        child: Row(
                          children: <Widget>[
                            Icon(
                              completed
                                  ? Icons.check_circle_rounded
                                  : Icons.timelapse_rounded,
                              size: 19,
                              color: palette.success,
                            ),
                            const SizedBox(width: 9),
                            Expanded(
                              child: Text(
                                completed
                                    ? 'Duty explored — added to your learning progress.'
                                    : 'Marking this duty as read…',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: palette.success,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      FadeSlideIn(
                        child: DetailSectionCard(
                          icon: Icons.subject_rounded,
                          title: 'Overview',
                          accent: accent,
                          child: Text(
                            duty.overview,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14,
                              height: 1.72,
                              color: palette.textPrimary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 70),
                        child: DetailSectionCard(
                          icon: Icons.assignment_turned_in_rounded,
                          title: 'What employers must do',
                          accent: accent,
                          child: Column(
                            children: <Widget>[
                              for (final String item in duty.obligations)
                                BulletItem(text: item),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 120),
                        child: DetailSectionCard(
                          icon: Icons.build_circle_rounded,
                          title: 'How good employers do it',
                          accent: AppColors.teal,
                          child: Column(
                            children: <Widget>[
                              for (final String step in duty.practicalSteps)
                                BulletItem(
                                  text: step,
                                  icon: Icons.arrow_forward_rounded,
                                  color: readableAccent(context, AppColors.teal),
                                ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 160),
                        child: DetailSectionCard(
                          icon: Icons.gavel_rounded,
                          title: 'Laws & standards',
                          accent: AppColors.royal,
                          child: Column(
                            children: <Widget>[
                              for (int i = 0; i < duty.laws.length; i++) ...[
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Padding(
                                      padding: const EdgeInsets.only(top: 2),
                                      child: Icon(
                                        Icons.menu_book_rounded,
                                        size: 17,
                                        color: AppColors.royal,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Text(
                                            duty.laws[i].name,
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: 13.2,
                                              fontWeight: FontWeight.w700,
                                              height: 1.4,
                                              color: palette.textPrimary,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            duty.laws[i].note,
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: 12.2,
                                              height: 1.55,
                                              color: palette.textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                if (i != duty.laws.length - 1)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 10,
                                    ),
                                    child: Divider(
                                      height: 1,
                                      color: palette.border,
                                    ),
                                  ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 210),
                        child: DetailSectionCard(
                          icon: Icons.cases_rounded,
                          title: 'In practice',
                          accent: AppColors.goldDark,
                          tintedBackground: palette.goldSoft,
                          child: Text(
                            duty.example,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13.8,
                              height: 1.72,
                              color: palette.textPrimary,
                            ),
                          ),
                        ),
                      ),
                      if (related.isNotEmpty) ...<Widget>[
                        const SizedBox(height: 24),
                        Row(
                          children: <Widget>[
                            Icon(Icons.hub_rounded, size: 20, color: accent),
                            const SizedBox(width: 8),
                            Text(
                              'Glossary terms for this duty',
                              style: context.textTheme.titleMedium,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 9,
                          runSpacing: 9,
                          children: related
                              .map(
                                (GlossaryTerm term) => PressScale(
                                  onTap: () => Navigator.of(context).pushNamed(
                                    AppRoutes.term,
                                    arguments: term,
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 13,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: palette.surface,
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(color: palette.border),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: <Widget>[
                                        Icon(
                                          Icons.arrow_outward_rounded,
                                          size: 14,
                                          color: accent,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          term.term,
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 12.2,
                                            fontWeight: FontWeight.w600,
                                            color: palette.textPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                      const SizedBox(height: 26),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: palette.surfaceAlt.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          'Educational guide only, not legal advice. Duties vary with the state, industry and number of workers. If your employer is not meeting these standards, raise it in writing with HR or a grievance channel.',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.2,
                            height: 1.55,
                            color: palette.textSecondary,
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
