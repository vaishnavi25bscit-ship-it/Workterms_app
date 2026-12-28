import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/detail_hero.dart';
import '../../data/agreement_data.dart';
import '../../models/learning_models.dart';
import '../../services/progress_service.dart';

/// Work Agreement Learning module — twelve clauses to decode.
class AgreementsListScreen extends StatelessWidget {
  const AgreementsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProgressService progress = context.watch<ProgressService>();
    final AppPalette palette = context.palette;
    final double screenWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: DetailHero(
              accent: AppColors.royal,
              eyebrow: 'Learn  •  Work Agreement',
              title: 'Decode your appointment letter',
              subtitle:
                  'Twelve clauses that appear in almost every offer letter and employment contract — what they mean, what to check and what to question before you sign.',
              icon: Icons.description_rounded,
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
                      '${progress.completedClausesCount} of ${progress.totalClauses} clauses studied',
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
                      final int columns = c.maxWidth >= 820 ? 2 : 1;
                      const double gap = 13;
                      final double cardWidth =
                          (c.maxWidth - (columns - 1) * gap) / columns;
                      return Column(
                        children: <Widget>[
                          Wrap(
                            spacing: gap,
                            runSpacing: gap,
                            children: <Widget>[
                              for (int i = 0; i < agreementClauses.length; i++)
                                SizedBox(
                                  width: cardWidth,
                                  child: FadeSlideIn(
                                    delay: Duration(milliseconds: 50 + i * 35),
                                    child: _ClauseCard(
                                      clause: agreementClauses[i],
                                      index: i,
                                      completed: progress.isClauseCompleted(
                                        agreementClauses[i].id,
                                      ),
                                      onTap: () => Navigator.of(context)
                                          .pushNamed(
                                        AppRoutes.agreementDetail,
                                        arguments: agreementClauses[i],
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: palette.surfaceAlt.withValues(alpha: 0.7),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Icon(
                                  Icons.lightbulb_rounded,
                                  size: 19,
                                  color: readableAccent(
                                    context,
                                    AppColors.goldDark,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    'A contract is negotiable until both sides sign. If a clause feels unclear, ask for it in writing before joining — never rely on a verbal promise.',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12.2,
                                      height: 1.6,
                                      color: palette.textSecondary,
                                    ),
                                  ),
                                ),
                              ],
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

class _ClauseCard extends StatelessWidget {
  const _ClauseCard({
    required this.clause,
    required this.index,
    required this.completed,
    required this.onTap,
  });

  final AgreementClause clause;
  final int index;
  final bool completed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color accent = readableAccent(context, clause.accent);

    return AppCard(
      key: Key('clause_card_${clause.id}'),
      onTap: onTap,
      padding: const EdgeInsets.all(15),
      radius: 22,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: context.isDark ? 0.22 : 0.11),
                  borderRadius: BorderRadius.circular(15),
                ),
                alignment: Alignment.center,
                child: Text(
                  '${index + 1}'.padLeft(2, '0'),
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: accent,
                  ),
                ),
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
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: accent.withValues(
                          alpha: context.isDark ? 0.22 : 0.11,
                        ),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        clause.tag,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10.2,
                          fontWeight: FontWeight.w700,
                          color: accent,
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (completed)
                      Text(
                        'Studied',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10.2,
                          fontWeight: FontWeight.w600,
                          color: palette.success,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 7),
                Text(
                  clause.title,
                  style: context.textTheme.titleMedium?.copyWith(fontSize: 15.5),
                ),
                const SizedBox(height: 4),
                Text(
                  clause.plainMeaning,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodySmall?.copyWith(height: 1.55),
                ),
                const SizedBox(height: 10),
                Row(
                  children: <Widget>[
                    Icon(clause.icon, size: 16, color: accent),
                    const SizedBox(width: 6),
                    Text(
                      'Read the clause',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.6,
                        fontWeight: FontWeight.w600,
                        color: accent,
                      ),
                    ),
                    const Spacer(),
                    Icon(Icons.arrow_forward_rounded, size: 18, color: accent),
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
