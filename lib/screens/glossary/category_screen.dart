import 'package:flutter/material.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/detail_hero.dart';
import '../../data/glossary_data.dart';
import '../../models/glossary_term.dart';

/// Lists every term inside one glossary category.
class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key, required this.category});

  final GlossaryCategory category;

  @override
  Widget build(BuildContext context) {
    final List<GlossaryTerm> terms = GlossaryData.byCategory(category);
    final Color accent = readableAccent(context, category.accent);

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: DetailHero(
              accent: category.accent,
              eyebrow: '${terms.length} terms',
              title: category.label,
              subtitle: category.description,
              icon: category.icon,
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 44),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1080),
                  child: LayoutBuilder(
                    builder:
                        (BuildContext context, BoxConstraints constraints) {
                      final double width = constraints.maxWidth;
                      final int columns = width >= 780 ? 2 : 1;
                      const double gap = 12;
                      final double cardWidth =
                          (width - (columns - 1) * gap) / columns;
                      return Wrap(
                        spacing: gap,
                        runSpacing: gap,
                        children: <Widget>[
                          for (int i = 0; i < terms.length; i++)
                            SizedBox(
                              key: ValueKey<String>('category_term_${terms[i].id}'),
                              width: cardWidth,
                              child: FadeSlideIn(
                                delay: Duration(
                                  milliseconds: (i.clamp(0, 8)) * 35,
                                ),
                                child: _TermListCard(
                                  term: terms[i],
                                  accent: accent,
                                  onTap: () => Navigator.of(context).pushNamed(
                                    AppRoutes.term,
                                    arguments: terms[i],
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

class _TermListCard extends StatelessWidget {
  const _TermListCard({
    required this.term,
    required this.accent,
    required this.onTap,
  });

  final GlossaryTerm term;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(15),
      radius: 20,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: context.isDark ? 0.22 : 0.11),
              borderRadius: BorderRadius.circular(13),
            ),
            alignment: Alignment.center,
            child: Text(
              term.initial,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: accent,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(term.term, style: context.textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(
                  term.shortDefinition,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.2,
                    height: 1.5,
                    color: palette.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: palette.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
