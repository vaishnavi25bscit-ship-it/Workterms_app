import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_logo.dart';
import '../../core/widgets/common_widgets.dart';
import '../bookmarks/bookmarks_screen.dart';
import '../glossary/glossary_screen.dart';
import '../home/home_screen.dart';
import '../learn/learn_screen.dart';
import '../profile/profile_screen.dart';

/// Root scaffold for signed-in users with the five primary tabs.
class MainShell extends StatefulWidget {
  const MainShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _index;

  static const List<_NavDestination> _destinations = <_NavDestination>[
    _NavDestination('home', 'Home', Icons.home_rounded),
    _NavDestination('glossary', 'Glossary', Icons.menu_book_rounded),
    _NavDestination('learn', 'Learn', Icons.school_rounded),
    _NavDestination('saved', 'Saved', Icons.bookmark_rounded),
    _NavDestination('profile', 'Profile', Icons.person_rounded),
  ];

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex.clamp(0, _destinations.length - 1);
  }

  void _select(int index) {
    if (index == _index) return;
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() => _index = index);
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final double width = MediaQuery.sizeOf(context).width;
    final bool wide = width >= 960;

    final List<Widget> pages = <Widget>[
      HomeScreen(onNavigateTab: _select),
      const GlossaryScreen(),
      LearnScreen(onNavigateTab: _select),
      BookmarksScreen(onNavigateTab: _select),
      ProfileScreen(onNavigateTab: _select),
    ];

    final Widget content = IndexedStack(
      index: _index,
      children: <Widget>[
        for (int i = 0; i < pages.length; i++)
          TickerMode(enabled: i == _index, child: pages[i]),
      ],
    );

    return Scaffold(
      backgroundColor: palette.background,
      body: wide
          ? Row(
              children: <Widget>[
                _SideRail(
                  currentIndex: _index,
                  destinations: _destinations,
                  onSelect: _select,
                  expanded: width >= 1240,
                ),
                Expanded(child: content),
              ],
            )
          : content,
      bottomNavigationBar: wide
          ? null
          : _BottomNavBar(currentIndex: _index, onSelect: _select),
    );
  }
}

class _NavDestination {
  const _NavDestination(this.id, this.label, this.icon);

  final String id;
  final String label;
  final IconData icon;
}

class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar({required this.currentIndex, required this.onSelect});

  final int currentIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return Container(
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
        border: Border.all(color: palette.border),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: palette.shadow,
            blurRadius: 26,
            offset: const Offset(0, -8),
            spreadRadius: -10,
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),
          child: Row(
            children: <Widget>[
              for (int i = 0; i < _MainShellState._destinations.length; i++)
                Expanded(
                  child: _BottomNavItem(
                    key: Key('nav_${_MainShellState._destinations[i].id}'),
                    destination: _MainShellState._destinations[i],
                    selected: i == currentIndex,
                    onTap: () => onSelect(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  const _BottomNavItem({
    super.key,
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  final _NavDestination destination;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color activeColor = context.isDark
        ? AppColors.goldLight
        : AppColors.navy;
    final Color inactiveColor = palette.textMuted;

    return Semantics(
      button: true,
      selected: selected,
      label: destination.label,
      child: PressScale(
        onTap: onTap,
        pressedScale: 0.93,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            decoration: BoxDecoration(
              color: selected
                  ? AppColors.gold.withValues(
                      alpha: context.isDark ? 0.16 : 0.16,
                    )
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                AnimatedContainer(
                  duration: const Duration(milliseconds: 240),
                  curve: Curves.easeOutCubic,
                  width: 38,
                  height: 30,
                  decoration: BoxDecoration(
                    color: selected ? palette.gold : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: selected
                        ? <BoxShadow>[
                            BoxShadow(
                              color: palette.gold.withValues(alpha: 0.32),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                              spreadRadius: -3,
                            ),
                          ]
                        : null,
                  ),
                  child: Icon(
                    destination.icon,
                    size: 19,
                    color: selected ? AppColors.navyDeep : inactiveColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  destination.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.2,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    letterSpacing: 0.1,
                    color: selected ? activeColor : inactiveColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SideRail extends StatelessWidget {
  const _SideRail({
    required this.currentIndex,
    required this.destinations,
    required this.onSelect,
    this.expanded = true,
  });

  final int currentIndex;
  final List<_NavDestination> destinations;
  final ValueChanged<int> onSelect;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
      width: expanded ? 256 : 98,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[
            palette.surface,
            Color.lerp(palette.surface, palette.surfaceAlt, 0.55)!,
          ],
        ),
        border: Border(right: BorderSide(color: palette.border)),
      ),
      child: SafeArea(
        right: false,
        child: expanded
            ? _buildExpanded(context, palette)
            : _buildCompact(context, palette),
      ),
    );
  }

  Widget _buildExpanded(BuildContext context, AppPalette palette) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SizedBox(height: 22),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: BrandLockup(logoSize: 42, fontSize: 17, axis: Axis.horizontal),
        ),
        const SizedBox(height: 30),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 26),
          child: Row(
            children: <Widget>[
              Container(
                width: 16,
                height: 2,
                decoration: BoxDecoration(
                  color: AppColors.gold,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'WORKSPACE',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 9.4,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.35,
                  color: palette.textMuted,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        for (int i = 0; i < destinations.length; i++)
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
            child: _RailItem(
              key: Key('nav_${destinations[i].id}'),
              destination: destinations[i],
              selected: i == currentIndex,
              onTap: () => onSelect(i),
              expanded: true,
            ),
          ),
        const Spacer(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: AppColors.navyGradient,
              borderRadius: BorderRadius.circular(20),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: AppColors.navyDeep.withValues(alpha: 0.22),
                  blurRadius: 22,
                  offset: const Offset(0, 12),
                  spreadRadius: -8,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: AppColors.gold.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(
                      color: AppColors.gold.withValues(alpha: 0.30),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.verified_user_rounded,
                    size: 18,
                    color: AppColors.goldLight,
                  ),
                ),
                const SizedBox(height: 11),
                const Text(
                  'Private by design',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Your progress stays on this device — no account servers, no tracking.',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.4,
                    fontWeight: FontWeight.w400,
                    height: 1.5,
                    color: Colors.white.withValues(alpha: 0.62),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Center(
          child: Text(
            'WORKTERMS  •  v1.0.0',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 8.4,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.3,
              color: palette.textMuted.withValues(alpha: 0.8),
            ),
          ),
        ),
        const SizedBox(height: 18),
      ],
    );
  }

  Widget _buildCompact(BuildContext context, AppPalette palette) {
    return Column(
      children: <Widget>[
        const SizedBox(height: 18),
        const WorkTermsLogo(size: 44),
        const SizedBox(height: 10),
        Text(
          'WORKTERMS',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 7.8,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.0,
            color: palette.textPrimary,
          ),
        ),
        const SizedBox(height: 24),
        for (int i = 0; i < destinations.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _RailItem(
              key: Key('nav_${destinations[i].id}'),
              destination: destinations[i],
              selected: i == currentIndex,
              onTap: () => onSelect(i),
              expanded: false,
            ),
          ),
        const Spacer(),
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Icon(
            Icons.lock_outline_rounded,
            size: 16,
            color: palette.textMuted,
          ),
        ),
      ],
    );
  }
}

class _RailItem extends StatelessWidget {
  const _RailItem({
    super.key,
    required this.destination,
    required this.selected,
    required this.onTap,
    required this.expanded,
  });

  final _NavDestination destination;
  final bool selected;
  final VoidCallback onTap;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final bool dark = context.isDark;

    if (expanded) {
      final Color fg = selected
          ? (dark ? AppColors.navyDeep : Colors.white)
          : palette.textSecondary;
      final Color bg = selected
          ? (dark ? AppColors.gold : AppColors.navy)
          : Colors.transparent;
      return Semantics(
        button: true,
        selected: selected,
        label: destination.label,
        child: PressScale(
          onTap: onTap,
          pressedScale: 0.98,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(16),
              boxShadow: selected
                  ? <BoxShadow>[
                      BoxShadow(
                        color: (dark ? AppColors.gold : AppColors.navy)
                            .withValues(alpha: 0.24),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                        spreadRadius: -6,
                      ),
                    ]
                  : null,
            ),
            child: Row(
              children: <Widget>[
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: selected
                        ? (dark
                              ? AppColors.navy.withValues(alpha: 0.12)
                              : Colors.white.withValues(alpha: 0.12))
                        : palette.surfaceAlt.withValues(alpha: 0.75),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    destination.icon,
                    size: 19,
                    color: selected
                        ? (dark ? AppColors.navyDeep : AppColors.goldLight)
                        : palette.textSecondary,
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Text(
                    destination.label,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.8,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      color: fg,
                    ),
                  ),
                ),
                if (selected)
                  Container(
                    width: 5,
                    height: 5,
                    decoration: BoxDecoration(
                      color: dark ? AppColors.navyDeep : AppColors.goldLight,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    }

    final Color activeColor = dark ? AppColors.goldLight : AppColors.navy;
    return Semantics(
      button: true,
      selected: selected,
      label: destination.label,
      child: PressScale(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width: 78,
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: selected
                ? palette.gold.withValues(alpha: 0.16)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(
                destination.icon,
                size: 22,
                color: selected ? activeColor : palette.textMuted,
              ),
              const SizedBox(height: 4),
              Text(
                destination.label,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10.2,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected ? activeColor : palette.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
