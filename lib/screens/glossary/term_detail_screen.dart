import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/bookmark_button.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/detail_hero.dart';
import '../../data/glossary_data.dart';
import '../../models/glossary_term.dart';
import '../../services/bookmark_service.dart';
import '../../services/progress_service.dart';

/// Detailed learning page for one glossary term.
class TermDetailScreen extends StatefulWidget {
  const TermDetailScreen({super.key, required this.term});

  final GlossaryTerm term;

  @override
  State<TermDetailScreen> createState() => _TermDetailScreenState();
}

class _TermDetailScreenState extends State<TermDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<ProgressService>().markTermViewed(widget.term.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final GlossaryTerm term = widget.term;
    final Color accent = readableAccent(context, term.category.accent);
    final List<GlossaryTerm> related = GlossaryData.relatedTerms(term);

    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: <Widget>[
            DetailHero(
              accent: term.category.accent,
              eyebrow: term.category.label,
              title: term.term,
              subtitle: term.shortDefinition,
              icon: term.category.icon,
              trailing: BookmarkButton(
                key: const Key('bookmark_toggle'),
                type: BookmarkType.term,
                id: term.id,
                onDark: true,
                size: 44,
              ),
            ),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 22, 20, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      FadeSlideIn(
                        child: DetailSectionCard(
                          icon: Icons.menu_book_rounded,
                          title: 'Definition',
                          accent: accent,
                          child: Text(
                            term.definition,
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
                          icon: Icons.lightbulb_rounded,
                          title: 'In simple words',
                          accent: AppColors.goldDark,
                          tintedBackground: palette.goldSoft,
                          child: Text(
                            term.simpleExplanation,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              height: 1.7,
                              color: palette.textPrimary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 140),
                        child: DetailSectionCard(
                          icon: Icons.cases_rounded,
                          title: 'Practical example',
                          accent: accent,
                          child: Text(
                            term.example,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13.8,
                              height: 1.72,
                              color: palette.textPrimary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 210),
                        child: DetailSectionCard(
                          icon: Icons.verified_rounded,
                          title: 'Why it matters',
                          accent: palette.success,
                          child: Text(
                            term.importance,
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
                        FadeSlideIn(
                          delay: const Duration(milliseconds: 260),
                          child: Row(
                            children: <Widget>[
                              Icon(Icons.hub_rounded, size: 20, color: accent),
                              const SizedBox(width: 8),
                              Text(
                                'Related terms',
                                style: context.textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 9,
                          runSpacing: 9,
                          children: related
                              .map(
                                (GlossaryTerm r) => PressScale(
                                  onTap: () => Navigator.of(context).pushNamed(
                                    AppRoutes.term,
                                    arguments: r,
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
                                          r.term,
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
                      const SizedBox(height: 28),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: palette.surfaceAlt.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Icon(Icons.info_outline_rounded,
                                size: 16, color: palette.textMuted),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'This explanation is for general education and is not legal advice. Employment terms and laws can vary by role, state and organisation.',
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
