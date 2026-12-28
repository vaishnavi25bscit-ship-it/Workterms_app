import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/bookmark_button.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/search_widgets.dart';
import '../../core/widgets/text_widgets.dart';
import '../../data/agreement_data.dart';
import '../../data/employer_data.dart';
import '../../data/glossary_data.dart';
import '../../data/rights_data.dart';
import '../../models/glossary_term.dart';
import '../../models/learning_models.dart';
import '../../services/bookmark_service.dart';
import '../../services/progress_service.dart';

enum _SavedFilter { all, terms, rights, clauses }

/// Saved tab — bookmarked glossary terms, rights/employer topics and clauses.
class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({super.key, required this.onNavigateTab});

  /// Switches the MainShell tab (0 Home, 1 Glossary, 2 Learn, 3 Saved, 4 Profile).
  final ValueChanged<int> onNavigateTab;

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  _SavedFilter _filter = _SavedFilter.all;

  int _countFor(_SavedFilter filter, BookmarkService bookmarks) {
    switch (filter) {
      case _SavedFilter.all:
        return bookmarks.total;
      case _SavedFilter.terms:
        return bookmarks.countOf(BookmarkType.term);
      case _SavedFilter.rights:
        return bookmarks.countOf(BookmarkType.right);
      case _SavedFilter.clauses:
        return bookmarks.countOf(BookmarkType.clause);
    }
  }

  List<_SavedEntry> _entriesFor(BookmarkService bookmarks) {
    final List<_SavedEntry> entries = <_SavedEntry>[];

    if (_filter == _SavedFilter.all || _filter == _SavedFilter.terms) {
      for (final String id in bookmarks.idsOf(BookmarkType.term).reversed) {
        final GlossaryTerm? term = GlossaryData.byId(id);
        if (term == null) continue;
        entries.add(
          _SavedEntry(
            type: BookmarkType.term,
            id: term.id,
            title: term.term,
            subtitle: term.shortDefinition,
            icon: term.category.icon,
            accent: term.category.accent,
            typeLabel: 'Glossary term',
            onOpen: (BuildContext context) =>
                Navigator.of(context)
                    .pushNamed(AppRoutes.term, arguments: term),
          ),
        );
      }
    }

    if (_filter == _SavedFilter.all || _filter == _SavedFilter.rights) {
      for (final String id in bookmarks.idsOf(BookmarkType.right).reversed) {
        RightsTopic? topic;
        for (final RightsTopic t in rightsTopics) {
          if (t.id == id) {
            topic = t;
            break;
          }
        }
        if (topic != null) {
          entries.add(
            _SavedEntry(
              type: BookmarkType.right,
              id: topic.id,
              title: topic.title,
              subtitle: topic.tagline,
              icon: topic.icon,
              accent: topic.accent,
              typeLabel: 'Employee right',
              onOpen: (BuildContext context) =>
                  Navigator.of(context)
                      .pushNamed(AppRoutes.rightsDetail, arguments: topic),
            ),
          );
          continue;
        }
        EmployerResponsibility? duty;
        for (final EmployerResponsibility d in employerResponsibilities) {
          if (d.id == id) {
            duty = d;
            break;
          }
        }
        if (duty != null) {
          entries.add(
            _SavedEntry(
              type: BookmarkType.right,
              id: duty.id,
              title: duty.title,
              subtitle: duty.tagline,
              icon: duty.icon,
              accent: duty.accent,
              typeLabel: 'Employer duty',
              onOpen: (BuildContext context) =>
                  Navigator.of(context)
                      .pushNamed(AppRoutes.employerDetail, arguments: duty),
            ),
          );
        }
      }
    }

    if (_filter == _SavedFilter.all || _filter == _SavedFilter.clauses) {
      for (final String id in bookmarks.idsOf(BookmarkType.clause).reversed) {
        AgreementClause? clause;
        for (final AgreementClause c in agreementClauses) {
          if (c.id == id) {
            clause = c;
            break;
          }
        }
        if (clause == null) continue;
        entries.add(
          _SavedEntry(
            type: BookmarkType.clause,
            id: clause.id,
            title: clause.title,
            subtitle: clause.plainMeaning,
            icon: clause.icon,
            accent: clause.accent,
            typeLabel: 'Agreement clause',
            onOpen: (BuildContext context) =>
                Navigator.of(context)
                    .pushNamed(AppRoutes.agreementDetail, arguments: clause),
          ),
        );
      }
    }

    return entries;
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final BookmarkService bookmarks = context.watch<BookmarkService>();
    final ProgressService progress = context.watch<ProgressService>();
    final List<_SavedEntry> entries = _entriesFor(bookmarks);
    final double screenWidth = MediaQuery.sizeOf(context).width;

    final String signature =
        '${_filter.name}:${entries.map((_SavedEntry e) => '${e.type.key}:${e.id}').join(',')}';

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(top: 14, bottom: 40),
        child: ResponsiveCenter(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth >= 700 ? 28 : 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              FadeSlideIn(
                child: TabPageHeader(
                  title: 'Saved',
                  subtitle: 'Your personal shelf of terms, rights and clauses to revisit.',
                  trailing: IconTile(
                    icon: Icons.bookmark_rounded,
                    color: readableAccent(context, AppColors.goldDark),
                    size: 48,
                    iconSize: 24,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              FadeSlideIn(
                delay: const Duration(milliseconds: 40),
                child: _LearningSnapshot(
                  progress: progress,
                  savedCount: bookmarks.total,
                  onOpenProgress: () =>
                      Navigator.of(context).pushNamed(AppRoutes.progress),
                ),
              ),
              const SizedBox(height: 16),
              FadeSlideIn(
                delay: const Duration(milliseconds: 50),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    _FilterChip(
                      key: const Key('saved_filter_all'),
                      label: 'All',
                      count: _countFor(_SavedFilter.all, bookmarks),
                      selected: _filter == _SavedFilter.all,
                      onTap: () => setState(() => _filter = _SavedFilter.all),
                    ),
                    _FilterChip(
                      key: const Key('saved_filter_terms'),
                      label: 'Terms',
                      count: _countFor(_SavedFilter.terms, bookmarks),
                      selected: _filter == _SavedFilter.terms,
                      onTap: () => setState(() => _filter = _SavedFilter.terms),
                    ),
                    _FilterChip(
                      key: const Key('saved_filter_rights'),
                      label: 'Rights & Duties',
                      count: _countFor(_SavedFilter.rights, bookmarks),
                      selected: _filter == _SavedFilter.rights,
                      onTap: () =>
                          setState(() => _filter = _SavedFilter.rights),
                    ),
                    _FilterChip(
                      key: const Key('saved_filter_clauses'),
                      label: 'Clauses',
                      count: _countFor(_SavedFilter.clauses, bookmarks),
                      selected: _filter == _SavedFilter.clauses,
                      onTap: () =>
                          setState(() => _filter = _SavedFilter.clauses),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 260),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                child: entries.isEmpty
                    ? _buildEmpty(context, bookmarks)
                    : Column(
                        key: ValueKey<String>(signature),
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            '${entries.length} saved ${entries.length == 1 ? 'item' : 'items'}',
                            style: context.textTheme.titleSmall?.copyWith(
                              fontSize: 13,
                              color: palette.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 10),
                          LayoutBuilder(
                            builder:
                                (
                                  BuildContext context,
                                  BoxConstraints constraints,
                                ) {
                                  final int columns =
                                      constraints.maxWidth >= 820 ? 2 : 1;
                                  const double gap = 12;
                                  final double cardWidth =
                                      (constraints.maxWidth -
                                          (columns - 1) * gap) /
                                      columns;
                                  return Wrap(
                                    spacing: gap,
                                    runSpacing: gap,
                                    children: <Widget>[
                                      for (final _SavedEntry entry in entries)
                                        SizedBox(
                                          width: cardWidth,
                                          child: _SavedItemCard(
                                            key: Key(
                                              'saved_item_${entry.type.key}_${entry.id}',
                                            ),
                                            entry: entry,
                                          ),
                                        ),
                                    ],
                                  );
                                },
                          ),
                          const SizedBox(height: 18),
                          Center(
                            child: Text(
                              'Tap the bookmark icon on any card to remove it from this list.',
                              textAlign: TextAlign.center,
                              style: context.textTheme.bodySmall?.copyWith(
                                fontSize: 11.3,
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
    );
  }

  Widget _buildEmpty(BuildContext context, BookmarkService bookmarks) {
    if (bookmarks.total == 0) {
      return EmptyState(
        key: const ValueKey<String>('saved_empty_total'),
        icon: Icons.bookmark_border_rounded,
        title: 'Nothing saved yet',
        message: 'Tap the bookmark icon on any glossary term, employee right or agreement clause and it will wait for you here.',
        actionLabel: 'Explore the glossary',
        onAction: () => widget.onNavigateTab(1),
      );
    }
    return Padding(
      key: ValueKey<String>('saved_empty_${_filter.name}'),
      padding: const EdgeInsets.only(top: 8),
      child: EmptyState(
        compact: true,
        icon: Icons.filter_alt_off_rounded,
        title:
            'No ${_filter == _SavedFilter.terms
                ? 'terms'
                : _filter == _SavedFilter.rights
                ? 'rights or duties'
                : 'clauses'} saved yet',
        message: 'You have saved items in other categories. Switch to “All” to see everything, or bookmark something new while exploring.',
        actionLabel: 'Show all saved',
        onAction: () => setState(() => _filter = _SavedFilter.all),
      ),
    );
  }
}

/// Compact progress snapshot pinned above the saved list so learners can see
/// their completion percentage and unlocked achievements at a glance.
class _LearningSnapshot extends StatelessWidget {
  const _LearningSnapshot({
    required this.progress,
    required this.savedCount,
    required this.onOpenProgress,
  });

  final ProgressService progress;
  final int savedCount;
  final VoidCallback onOpenProgress;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color accent = readableAccent(context, AppColors.goldDark);

    return PressScale(
      key: const Key('saved_snapshot'),
      onTap: onOpenProgress,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              palette.surface,
              Color.lerp(palette.surface, AppColors.gold, 0.08)!,
            ],
          ),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.gold.withValues(alpha: 0.32)),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: palette.shadow,
              blurRadius: 22,
              offset: const Offset(0, 10),
              spreadRadius: -10,
            ),
          ],
        ),
        child: Row(
          children: <Widget>[
            AnimatedProgressRing(
              progress: progress.progress,
              size: 62,
              strokeWidth: 6,
              color: accent,
              backgroundColor: palette.border.withValues(alpha: 0.7),
              center: Text(
                '${progress.progressPercent}%',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                  color: palette.textPrimary,
                ),
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Your learning snapshot',
                    style: context.textTheme.titleSmall?.copyWith(
                      fontSize: 13.4,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${progress.completedLearningItems} of ${progress.totalLearningItems} milestones complete',
                    style: context.textTheme.bodySmall?.copyWith(
                      fontSize: 11.4,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: <Widget>[
                      TagPill(
                        label: '${progress.unlockedAchievements} badges',
                        color: accent,
                        icon: Icons.emoji_events_rounded,
                        dense: true,
                      ),
                      TagPill(
                        label: '$savedCount saved',
                        color: palette.textSecondary,
                        icon: Icons.bookmark_rounded,
                        dense: true,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Icon(Icons.insights_rounded, size: 20, color: accent),
          ],
        ),
      ),
    );
  }
}

class _SavedEntry {
  const _SavedEntry({
    required this.type,
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
    required this.typeLabel,
    required this.onOpen,
  });

  final BookmarkType type;
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;
  final String typeLabel;
  final void Function(BuildContext context) onOpen;
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    super.key,
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return PressScale(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? palette.navy : palette.surface,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: selected ? palette.navy : palette.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.2,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? Colors.white : palette.textPrimary,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              decoration: BoxDecoration(
                color: selected ? AppColors.gold : palette.surfaceAlt,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Text(
                '$count',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10.4,
                  fontWeight: FontWeight.w700,
                  color: selected ? AppColors.navyDeep : palette.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SavedItemCard extends StatelessWidget {
  const _SavedItemCard({super.key, required this.entry});

  final _SavedEntry entry;

  @override
  Widget build(BuildContext context) {
    final Color accent = readableAccent(context, entry.accent);

    return AppCard(
      onTap: () => entry.onOpen(context),
      padding: const EdgeInsets.all(14),
      radius: 22,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          IconTile(
            icon: entry.icon,
            color: accent,
            size: 46,
            iconSize: 23,
            radius: 14,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  entry.typeLabel.toUpperCase(),
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 9.4,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.9,
                    color: accent,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  entry.title,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontSize: 14.6,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  entry.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodySmall?.copyWith(height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          BookmarkButton(type: entry.type, id: entry.id, size: 38),
        ],
      ),
    );
  }
}
