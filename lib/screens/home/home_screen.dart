import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/apk_download_button.dart';
import '../../core/widgets/bookmark_button.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/search_widgets.dart';
import '../../core/widgets/text_widgets.dart';
import '../../data/glossary_data.dart';
import '../../models/glossary_term.dart';
import '../../models/user_account.dart';
import '../../services/auth_service.dart';
import '../../services/bookmark_service.dart';
import '../../services/progress_service.dart';

/// Home dashboard: greeting, search, daily term, categories and recent terms.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onNavigateTab});

  /// Switches the MainShell tab (0 Home, 1 Glossary, 2 Learn, 3 Saved, 4 Profile).
  final ValueChanged<int> onNavigateTab;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final UserAccount? user = context.watch<AuthService>().currentUser;
    final ProgressService progress = context.watch<ProgressService>();
    final String firstName = user?.firstName ?? 'there';
    final String initials = user?.initials ?? 'W';

    final GlossaryTerm dailyTerm = GlossaryData.dailyTerm();
    final List<GlossaryTerm> recentTerms = progress.recentViewedTerms(limit: 6);

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(top: 12, bottom: 38),
        child: ResponsiveCenter(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth >= 700 ? 28 : 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Greeting header.
              FadeSlideIn(
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            '${Formatters.greeting()},',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: palette.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            firstName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Let’s make work clearer today.',
                            style: context.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    PressScale(
                      key: const Key('home_avatar'),
                      onTap: () => onNavigateTab(4),
                      child: Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          gradient: AppColors.navyGradient,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.gold, width: 1.6),
                          boxShadow: <BoxShadow>[
                            BoxShadow(
                              color: palette.shadow,
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          initials,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.goldLight,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Search bar.
              FadeSlideIn(
                delay: const Duration(milliseconds: 50),
                child: SearchLaunchBar(
                  key: const Key('home_search_bar'),
                  onTap: () =>
                      Navigator.of(context).pushNamed(AppRoutes.search),
                ),
              ),
              const SizedBox(height: 20),

              // Daily legal term.
              FadeSlideIn(
                delay: const Duration(milliseconds: 100),
                child: _DailyTermCard(term: dailyTerm),
              ),
              const SizedBox(height: 14),

              // Learning progress summary.
              FadeSlideIn(
                delay: const Duration(milliseconds: 150),
                child: AppCard(
                  key: const Key('home_progress_card'),
                  padding: const EdgeInsets.all(15),
                  radius: 20,
                  onTap: () =>
                      Navigator.of(context).pushNamed(AppRoutes.progress),
                  child: Row(
                    children: <Widget>[
                      AnimatedProgressRing(
                        progress: progress.progress,
                        size: 58,
                        strokeWidth: 6,
                        center: Text(
                          '${progress.progressPercent}%',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: palette.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Your learning journey',
                              style: context.textTheme.titleSmall?.copyWith(
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '${progress.completedLearningItems} of ${progress.totalLearningItems} milestones completed',
                              style: context.textTheme.bodySmall?.copyWith(
                                fontSize: 11.5,
                              ),
                            ),
                            const SizedBox(height: 9),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(100),
                              child: LinearProgressIndicator(
                                value: progress.progress,
                                minHeight: 5,
                                color: palette.gold,
                                backgroundColor: palette.border,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.chevron_right_rounded,
                        color: palette.textMuted,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 26),

              // Categories.
              FadeSlideIn(
                delay: const Duration(milliseconds: 200),
                child: SectionHeader(
                  title: 'Explore categories',
                  subtitle: 'Pick a topic and go deep.',
                  actionLabel: 'See all',
                  onAction: () => onNavigateTab(1),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 152,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  clipBehavior: Clip.none,
                  padding: const EdgeInsets.only(right: 4),
                  itemCount: GlossaryCategory.values.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (BuildContext context, int index) {
                    final GlossaryCategory category =
                        GlossaryCategory.values[index];
                    return SizedBox(
                      width: 152,
                      child: _CategoryTile(
                        category: category,
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.category, arguments: category),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 26),

              // Recently viewed terms.
              FadeSlideIn(
                delay: const Duration(milliseconds: 250),
                child: SectionHeader(
                  title: 'Recently viewed',
                  subtitle: recentTerms.isEmpty
                      ? null
                      : 'Pick up where you left off.',
                  actionLabel: recentTerms.isEmpty ? null : 'Glossary',
                  onAction: recentTerms.isEmpty ? null : () => onNavigateTab(1),
                ),
              ),
              const SizedBox(height: 12),
              if (recentTerms.isEmpty)
                FadeSlideIn(
                  delay: const Duration(milliseconds: 280),
                  child: AppCard(
                    padding: const EdgeInsets.all(16),
                    radius: 20,
                    onTap: () => onNavigateTab(1),
                    child: Row(
                      children: <Widget>[
                        IconTile(
                          icon: Icons.history_rounded,
                          color: readableAccent(context, AppColors.goldDark),
                          size: 46,
                          iconSize: 23,
                        ),
                        const SizedBox(width: 13),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                'No terms viewed yet',
                                style: context.textTheme.titleSmall?.copyWith(
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                'Open any glossary term and it will appear here for quick access.',
                                style: context.textTheme.bodySmall?.copyWith(
                                  fontSize: 11.6,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 6),
                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 18,
                          color: palette.gold,
                        ),
                      ],
                    ),
                  ),
                )
              else
                SizedBox(
                  height: 134,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    clipBehavior: Clip.none,
                    padding: const EdgeInsets.only(right: 4),
                    itemCount: recentTerms.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 12),
                    itemBuilder: (BuildContext context, int index) {
                      final GlossaryTerm term = recentTerms[index];
                      return SizedBox(
                        width: 222,
                        child: _RecentTermCard(
                          term: term,
                          onTap: () =>
                              Navigator.of(context)
                                  .pushNamed(AppRoutes.term, arguments: term),
                        ),
                      );
                    },
                  ),
                ),
              // Web-only shortcut to the signed Android release APK.
              if (kIsWeb) ...<Widget>[
                const ApkDownloadButton(topSpacing: 2),
                const SizedBox(height: 22),
              ] else
                const SizedBox(height: 26),

              Center(
                child: Text(
                  'Understand Your Work, Know Your Rights',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.2,
                    color: palette.textMuted,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Center(
                child: Text(
                  'Educational guide  •  Not legal advice',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.2,
                    color: palette.textMuted.withValues(alpha: 0.8),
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

class _DailyTermCard extends StatelessWidget {
  const _DailyTermCard({required this.term});

  final GlossaryTerm term;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      key: const Key('daily_term_card'),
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
              top: -66,
              right: -46,
              child: Container(
                width: 170,
                height: 170,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.gold.withValues(alpha: 0.12),
                ),
              ),
            ),
            Positioned(
              bottom: -80,
              right: 36,
              child: Container(
                width: 130,
                height: 130,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.045),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 14, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.gold.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(
                            color: AppColors.gold.withValues(alpha: 0.35),
                          ),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Icon(
                              Icons.wb_sunny_rounded,
                              size: 13,
                              color: AppColors.goldLight,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'TERM OF THE DAY',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 9.8,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.0,
                                color: AppColors.goldLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      BookmarkButton(
                        type: BookmarkType.term,
                        id: term.id,
                        onDark: true,
                        size: 38,
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    term.term,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                      height: 1.22,
                      letterSpacing: -0.3,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    term.shortDefinition,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.6,
                      height: 1.55,
                      color: Colors.white.withValues(alpha: 0.78),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: <Widget>[
                      PressScale(
                        onTap: () =>
                            Navigator.of(context)
                                .pushNamed(AppRoutes.term, arguments: term),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            gradient: AppColors.goldGradient,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Text(
                                'Read the term',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12.3,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.navyDeep,
                                ),
                              ),
                              SizedBox(width: 6),
                              Icon(
                                Icons.arrow_forward_rounded,
                                size: 16,
                                color: AppColors.navyDeep,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.09),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Text(
                          term.category.shortLabel,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                            color: Colors.white.withValues(alpha: 0.78),
                          ),
                        ),
                      ),
                    ],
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

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category, required this.onTap});

  final GlossaryCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color accent = readableAccent(context, category.accent);

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(13),
      radius: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          IconTile(
            icon: category.icon,
            color: accent,
            size: 42,
            iconSize: 21,
            radius: 13,
          ),
          const Spacer(),
          Text(
            category.label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13,
              fontWeight: FontWeight.w700,
              height: 1.28,
              color: palette.textPrimary,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            '${GlossaryData.countFor(category)} terms',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: accent,
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentTermCard extends StatelessWidget {
  const _RecentTermCard({required this.term, required this.onTap});

  final GlossaryTerm term;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color accent = readableAccent(context, term.category.accent);

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      radius: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              IconTile(
                icon: term.category.icon,
                color: accent,
                size: 32,
                iconSize: 16,
                radius: 10,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  term.category.shortLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.8,
                    fontWeight: FontWeight.w600,
                    color: accent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Expanded(
            child: Text(
              term.term,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                height: 1.3,
                color: palette.textPrimary,
              ),
            ),
          ),
          Row(
            children: <Widget>[
              Text(
                'Read again',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10.8,
                  fontWeight: FontWeight.w600,
                  color: palette.gold,
                ),
              ),
              const Spacer(),
              Icon(Icons.arrow_forward_rounded, size: 15, color: palette.gold),
            ],
          ),
        ],
      ),
    );
  }
}
