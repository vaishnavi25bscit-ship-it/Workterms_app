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

/// Detail page for one work-agreement clause.
class AgreementDetailScreen extends StatefulWidget {
  const AgreementDetailScreen({super.key, required this.clause});

  final AgreementClause clause;

  @override
  State<AgreementDetailScreen> createState() => _AgreementDetailScreenState();
}

class _AgreementDetailScreenState extends State<AgreementDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final ProgressService progress = context.read<ProgressService>();
      if (!progress.isClauseCompleted(widget.clause.id)) {
        progress.markClauseCompleted(widget.clause.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final AgreementClause clause = widget.clause;
    final Color accent = readableAccent(context, clause.accent);
    final bool completed =
        context.watch<ProgressService>().isClauseCompleted(clause.id);
    final List<GlossaryTerm> related = clause.relatedTermIds
        .map(GlossaryData.byId)
        .whereType<GlossaryTerm>()
        .toList(growable: false);

    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: <Widget>[
            DetailHero(
              accent: clause.accent,
              eyebrow: 'Agreement Clause  •  ${clause.tag}',
              title: clause.title,
              icon: clause.icon,
              trailing: BookmarkButton(
                key: const Key('bookmark_toggle'),
                type: BookmarkType.clause,
                id: clause.id,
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
                                    ? 'Clause studied — added to your learning progress.'
                                    : 'Marking this clause as studied…',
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
                          icon: Icons.translate_rounded,
                          title: 'What it means in plain language',
                          accent: accent,
                          child: Text(
                            clause.plainMeaning,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14.2,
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
                          icon: Icons.fact_check_rounded,
                          title: 'What you should check',
                          accent: accent,
                          child: Column(
                            children: <Widget>[
                              for (final String point in clause.keyPoints)
                                BulletItem(text: point),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 120),
                        child: DetailSectionCard(
                          icon: Icons.warning_amber_rounded,
                          title: 'Watch out for',
                          accent: palette.warning,
                          tintedBackground: palette.warningSoft,
                          child: Column(
                            children: <Widget>[
                              for (final String warning in clause.watchOuts)
                                BulletItem(
                                  text: warning,
                                  icon: Icons.error_outline_rounded,
                                  color: palette.warning,
                                ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 170),
                        child: DetailSectionCard(
                          icon: Icons.format_quote_rounded,
                          title: 'Sample wording',
                          accent: AppColors.royal,
                          child: Text(
                            clause.example,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13.4,
                              fontStyle: FontStyle.italic,
                              height: 1.72,
                              color: palette.textSecondary,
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
                              'Terms used in this clause',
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
                          'Educational guide only, not legal advice. Contract wording and enforceability vary. For an actual offer or dispute, have the full document reviewed by a qualified lawyer.',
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
