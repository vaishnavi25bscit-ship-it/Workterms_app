import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/search_widgets.dart';
import '../../core/widgets/text_widgets.dart';
import '../../data/glossary_data.dart';
import '../../models/glossary_term.dart';
import '../../services/search_history_service.dart';

/// Real-time glossary search with suggestions, history and friendly empty state.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  String _query = '';

  static const List<String> _popularSearches = <String>[
    'Salary',
    'Notice Period',
    'Probation Period',
    'Overtime',
    'PF',
    'Termination',
  ];

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _submit() {
    final String q = _query.trim();
    if (q.isEmpty) {
      _focusNode.requestFocus();
      return;
    }
    context.read<SearchHistoryService>().add(q);
    FocusScope.of(context).unfocus();
    setState(() {});
  }

  void _applyQuery(String query) {
    _controller.value = TextEditingValue(
      text: query,
      selection: TextSelection.collapsed(offset: query.length),
    );
    setState(() => _query = query);
    context.read<SearchHistoryService>().add(query);
    FocusScope.of(context).unfocus();
  }

  void _clear() {
    _controller.clear();
    setState(() => _query = '');
    _focusNode.requestFocus();
  }

  void _openTerm(GlossaryTerm term) {
    context.read<SearchHistoryService>().add(term.term);
    Navigator.of(context).pushNamed(AppRoutes.term, arguments: term);
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final String trimmed = _query.trim();
    final bool hasQuery = trimmed.isNotEmpty;
    final List<GlossaryTerm> results =
        hasQuery ? GlossaryData.search(trimmed) : const <GlossaryTerm>[];
    final List<GlossaryTerm> suggestions =
        hasQuery ? GlossaryData.suggestions(trimmed, limit: 5) : const <GlossaryTerm>[];

    final String stateKey = !hasQuery
        ? 'idle'
        : results.isEmpty
            ? 'empty'
            : 'results';

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
                  child: Row(
                    children: <Widget>[
                      PressScale(
                        key: const Key('search_back'),
                        onTap: () => Navigator.of(context).maybePop(),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: palette.surface,
                            shape: BoxShape.circle,
                            border: Border.all(color: palette.border),
                          ),
                          child: Icon(
                            Icons.arrow_back_rounded,
                            size: 20,
                            color: palette.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          key: const Key('glossary_search_field'),
                          controller: _controller,
                          focusNode: _focusNode,
                          autofocus: true,
                          textInputAction: TextInputAction.search,
                          autocorrect: false,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: palette.textPrimary,
                          ),
                          onChanged: (String value) =>
                              setState(() => _query = value),
                          onSubmitted: (_) => _submit(),
                          decoration: InputDecoration(
                            hintText: 'Search ${GlossaryData.all.length}+ work terms…',
                            fillColor: palette.surface,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 15,
                            ),
                            prefixIcon: Icon(
                              Icons.search_rounded,
                              color: palette.gold,
                              size: 22,
                            ),
                            prefixIconConstraints: const BoxConstraints(
                              minWidth: 42,
                              minHeight: 44,
                            ),
                            suffixIcon: hasQuery
                                ? IconButton(
                                    key: const Key('search_clear'),
                                    tooltip: 'Clear search',
                                    onPressed: _clear,
                                    icon: const Icon(
                                      Icons.close_rounded,
                                      size: 19,
                                    ),
                                  )
                                : null,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      PressScale(
                        key: const Key('search_submit'),
                        onTap: _submit,
                        child: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            gradient: AppColors.goldGradient,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: <BoxShadow>[
                              BoxShadow(
                                color: AppColors.gold.withValues(alpha: 0.30),
                                blurRadius: 14,
                                offset: const Offset(0, 6),
                                spreadRadius: -4,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.arrow_forward_rounded,
                            color: AppColors.navyDeep,
                            size: 22,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 240),
                    switchInCurve: Curves.easeOut,
                    switchOutCurve: Curves.easeIn,
                    child: _buildBody(
                      context: context,
                      stateKey: stateKey,
                      trimmed: trimmed,
                      results: results,
                      suggestions: suggestions,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody({
    required BuildContext context,
    required String stateKey,
    required String trimmed,
    required List<GlossaryTerm> results,
    required List<GlossaryTerm> suggestions,
  }) {
    if (stateKey == 'idle') {
      return _buildIdle(context);
    }
    if (stateKey == 'empty') {
      return _buildEmpty(context, trimmed);
    }
    return _buildResults(context, trimmed, results, suggestions);
  }

  Widget _buildIdle(BuildContext context) {
    final AppPalette palette = context.palette;
    final SearchHistoryService historyService =
        context.watch<SearchHistoryService>();
    final List<String> history = historyService.history;

    return ListView(
      key: const ValueKey<String>('idle'),
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 40),
      children: <Widget>[
        if (history.isNotEmpty) ...<Widget>[
          SectionHeader(
            title: 'Recent searches',
            actionLabel: 'Clear',
            onAction: () => context.read<SearchHistoryService>().clear(),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 9,
            runSpacing: 9,
            children: history
                .map(
                  (String q) => _QueryChip(
                    label: q,
                    icon: Icons.history_rounded,
                    onTap: () => _applyQuery(q),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 26),
        ],
        const SectionHeader(
          title: 'Popular searches',
          subtitle: 'Tap a keyword to see matching terms instantly.',
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 9,
          runSpacing: 9,
          children: _popularSearches
              .map(
                (String q) => _QueryChip(
                  label: q,
                  icon: Icons.trending_up_rounded,
                  onTap: () => _applyQuery(q),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 28),
        const SectionHeader(
          title: 'Browse by category',
          subtitle: 'Prefer to explore? Open a collection.',
        ),
        const SizedBox(height: 10),
        ...GlossaryCategory.values.map((GlossaryCategory category) {
          final Color accent = readableAccent(context, category.accent);
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: AppCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              radius: 18,
              onTap: () => Navigator.of(context).pushNamed(
                AppRoutes.category,
                arguments: category,
              ),
              child: Row(
                children: <Widget>[
                  IconTile(
                    icon: category.icon,
                    color: accent,
                    size: 42,
                    iconSize: 21,
                    radius: 13,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          category.label,
                          style: context.textTheme.titleSmall?.copyWith(
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${GlossaryData.countFor(category)} terms',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.5,
                            color: palette.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 15,
                    color: palette.textMuted,
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildEmpty(BuildContext context, String trimmed) {
    final AppPalette palette = context.palette;
    return ListView(
      key: const ValueKey<String>('empty'),
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
      children: <Widget>[
        EmptyState(
          icon: Icons.search_off_rounded,
          title: 'No matching terms found',
          message:
              'We couldn’t find anything for “$trimmed”. Check the spelling, try a shorter keyword, or explore one of the suggestions below.',
          actionLabel: 'Clear search',
          onAction: _clear,
        ),
        const SizedBox(height: 8),
        Center(
          child: Text(
            'Try a broader keyword',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: palette.textSecondary,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 9,
          runSpacing: 9,
          children: _popularSearches
              .take(4)
              .map(
                (String q) => _QueryChip(
                  label: q,
                  icon: Icons.search_rounded,
                  onTap: () => _applyQuery(q),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildResults(
    BuildContext context,
    String trimmed,
    List<GlossaryTerm> results,
    List<GlossaryTerm> suggestions,
  ) {
    final AppPalette palette = context.palette;
    return ListView(
      key: const ValueKey<String>('results'),
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
      children: <Widget>[
        if (suggestions.isNotEmpty) ...<Widget>[
          Text(
            'SUGGESTIONS',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.1,
              color: palette.textMuted,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: suggestions.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (BuildContext context, int index) {
                final GlossaryTerm s = suggestions[index];
                return _SuggestionChip(
                  term: s,
                  onTap: () => _applyQuery(s.term),
                );
              },
            ),
          ),
          const SizedBox(height: 18),
        ],
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                '${results.length} ${results.length == 1 ? 'result' : 'results'} for “$trimmed”',
                style: context.textTheme.titleSmall?.copyWith(
                  fontSize: 13.5,
                  color: palette.textPrimary,
                ),
              ),
            ),
            if (_focusNode.hasFocus)
              TextButton(
                onPressed: _submit,
                child: const Text('Done'),
              ),
          ],
        ),
        const SizedBox(height: 10),
        ...results.map(
          (GlossaryTerm term) => Padding(
            padding: const EdgeInsets.only(bottom: 11),
            child: FadeSlideIn(
              duration: const Duration(milliseconds: 300),
              offsetY: 10,
              child: _SearchResultCard(
                term: term,
                query: trimmed,
                onTap: () => _openTerm(term),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _QueryChip extends StatelessWidget {
  const _QueryChip({required this.label, required this.icon, required this.onTap});

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return PressScale(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
        decoration: BoxDecoration(
          color: palette.surface,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: palette.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(icon, size: 14, color: palette.gold),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: palette.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SuggestionChip extends StatelessWidget {
  const _SuggestionChip({required this.term, required this.onTap});

  final GlossaryTerm term;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return PressScale(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: palette.goldSoft,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: palette.gold.withValues(alpha: 0.32)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Icon(Icons.auto_awesome_rounded,
                size: 13, color: AppColors.gold),
            const SizedBox(width: 6),
            Text(
              term.term,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11.8,
                fontWeight: FontWeight.w600,
                color: context.isDark ? AppColors.goldLight : AppColors.navy,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchResultCard extends StatelessWidget {
  const _SearchResultCard({
    required this.term,
    required this.query,
    required this.onTap,
  });

  final GlossaryTerm term;
  final String query;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color accent = readableAccent(context, term.category.accent);

    return AppCard(
      key: ValueKey<String>('search_result_${term.id}'),
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      radius: 20,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          IconTile(
            icon: term.category.icon,
            color: accent,
            size: 46,
            iconSize: 22,
            radius: 14,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                HighlightedText(
                  text: term.term,
                  query: query,
                  style: context.textTheme.titleMedium?.copyWith(fontSize: 15),
                  maxLines: 2,
                ),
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
                const SizedBox(height: 8),
                TagPill(
                  label: term.category.label,
                  color: accent,
                  dense: true,
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Padding(
            padding: const EdgeInsets.only(top: 12),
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
