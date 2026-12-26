import 'package:flutter/material.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/search_widgets.dart';
import '../../core/widgets/text_widgets.dart';
import '../../data/glossary_data.dart';
import '../../models/glossary_term.dart';

/// Glossary tab: search entry + five interactive category cards.
class GlossaryScreen extends StatelessWidget {
  const GlossaryScreen({super.key});

  void _openSearch(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.search);
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(top: 14, bottom: 36),
        child: ResponsiveCenter(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.sizeOf(context).width >= 700 ? 28 : 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              FadeSlideIn(
                child: TabPageHeader(
                  title: 'Glossary',
                  subtitle:
                      '${GlossaryData.all.length} work terms explained in plain language.',
                  trailing: IconTile(
                    icon: Icons.auto_stories_rounded,
                    color: readableAccent(context, AppColors.goldDark),
                    size: 48,
                    iconSize: 24,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              FadeSlideIn(
                delay: const Duration(milliseconds: 60),
                child: SearchLaunchBar(
                  key: const Key('glossary_search_bar'),
                  hintText: 'Search ${GlossaryData.all.length}+ terms, like salary or notice…',
                  onTap: () => _openSearch(context),
                ),
              ),
              const SizedBox(height: 26),
              FadeSlideIn(
                delay: const Duration(milliseconds: 110),
                child: const SectionHeader(
                  title: 'Explore by category',
                  subtitle: 'Five focused collections to browse at your own pace.',
                ),
              ),
              const SizedBox(height: 14),
              LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  final double width = constraints.maxWidth;
                  final int columns = width >= 980 ? 3 : (width >= 620 ? 2 : 1);
                  const double gap = 14;
                  final double cardWidth =
                      (width - (columns - 1) * gap) / columns;
                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: GlossaryCategory.values.map((GlossaryCategory c) {
                      return SizedBox(
                        key: ValueKey<String>('category_${c.name}'),
                        width: cardWidth,
                        child: FadeSlideIn(
                          delay: Duration(
                            milliseconds: 140 + c.index * 45,
                          ),
                          child: _CategoryCard(
                            category: c,
                            onTap: () => Navigator.of(context).pushNamed(
                              AppRoutes.category,
                              arguments: c,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
              const SizedBox(height: 26),
              FadeSlideIn(
                delay: const Duration(milliseconds: 380),
                child: AppCard(
                  padding: const EdgeInsets.all(18),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: <Color>[
                      palette.navy,
                      palette.navyMid,
                    ],
                  ),
                  showBorder: false,
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: AppColors.gold.withValues(alpha: 0.35),
                          ),
                        ),
                        child: const Icon(
                          Icons.tips_and_updates_rounded,
                          color: AppColors.goldLight,
                          size: 23,
                        ),
                      ),
                      const SizedBox(width: 13),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            const Text(
                              'Not sure where to start?',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Search for a word from your offer letter or payslip — we will explain it simply.',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 11.8,
                                height: 1.55,
                                color: Colors.white.withValues(alpha: 0.72),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      PressScale(
                        onTap: () => _openSearch(context),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            gradient: AppColors.goldGradient,
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: const Icon(
                            Icons.search_rounded,
                            color: AppColors.navyDeep,
                            size: 21,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Center(
                child: Text(
                  'Educational content only  •  Not legal advice',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.5,
                    fontWeight: FontWeight.w500,
                    color: palette.textMuted,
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

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category, required this.onTap});

  final GlossaryCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color accent = readableAccent(context, category.accent);

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          IconTile(
            icon: category.icon,
            color: accent,
            size: 52,
            iconSize: 26,
            radius: 16,
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  category.label,
                  style: context.textTheme.titleMedium,
                ),
                const SizedBox(height: 5),
                Text(
                  category.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: palette.textSecondary,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 11),
                Row(
                  children: <Widget>[
                    TagPill(
                      label: '${GlossaryData.countFor(category)} terms',
                      color: accent,
                      icon: Icons.menu_book_rounded,
                      dense: true,
                    ),
                    const Spacer(),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 18,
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
