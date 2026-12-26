import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/apk_download_button.dart';
import '../../core/widgets/app_logo.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/text_widgets.dart';
import '../../models/user_account.dart';
import '../../services/auth_service.dart';
import '../../services/progress_service.dart';
import '../../services/settings_service.dart';

/// Profile tab: account details, appearance, notifications, links and logout.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.onNavigateTab});

  /// Switches the MainShell tab (0 Home, 1 Glossary, 2 Learn, 3 Saved, 4 Profile).
  final ValueChanged<int> onNavigateTab;

  Future<void> _confirmLogout(BuildContext context) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          icon: const Icon(Icons.logout_rounded, color: AppColors.gold, size: 30),
          title: const Text('Log out of WORKTERMS?'),
          content: const Text(
            'Your learning progress and bookmarks stay saved on this device. You can log back in anytime.',
          ),
          actions: <Widget>[
            TextButton(
              key: const Key('logout_cancel'),
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              key: const Key('logout_confirm'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.danger,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Log out'),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !context.mounted) return;
    await context.read<AuthService>().logout();
    if (!context.mounted) return;
    Navigator.of(context, rootNavigator: true).pushNamedAndRemoveUntil(
      AppRoutes.login,
      (Route<dynamic> _) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final UserAccount? user = context.watch<AuthService>().currentUser;
    final ProgressService progress = context.watch<ProgressService>();
    final SettingsService settings = context.watch<SettingsService>();
    final double screenWidth = MediaQuery.sizeOf(context).width;

    final String name = user?.name ?? 'WorkTerms User';
    final String email = user?.email ?? 'Not signed in';
    final String phone = user?.phone.trim() ?? '';
    final String initials = user?.initials ?? 'W';
    final String memberSince = user == null
        ? ''
        : 'Member since ${Formatters.date(user.createdAt)}';

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(top: 14, bottom: 44),
        child: ResponsiveCenter(
          padding: EdgeInsets.symmetric(horizontal: screenWidth >= 700 ? 28 : 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              FadeSlideIn(
                child: TabPageHeader(
                  title: 'Profile',
                  subtitle: 'Your account, preferences and learning at a glance.',
                  trailing: IconTile(
                    icon: Icons.person_rounded,
                    color: readableAccent(context, AppColors.royal),
                    size: 48,
                    iconSize: 24,
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Identity card.
              FadeSlideIn(
                delay: const Duration(milliseconds: 50),
                child: AppCard(
                  padding: EdgeInsets.zero,
                  showBorder: false,
                  radius: 26,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: <Color>[Color(0xFF0A1D3F), Color(0xFF173F78)],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(26),
                    child: Stack(
                      children: <Widget>[
                        Positioned(
                          top: -60,
                          right: -46,
                          child: Container(
                            width: 160,
                            height: 160,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.gold.withValues(alpha: 0.12),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(18),
                          child: Row(
                            children: <Widget>[
                              Container(
                                width: 62,
                                height: 62,
                                decoration: BoxDecoration(
                                  gradient: AppColors.goldGradient,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.5),
                                    width: 2,
                                  ),
                                  boxShadow: <BoxShadow>[
                                    BoxShadow(
                                      color: AppColors.gold.withValues(alpha: 0.35),
                                      blurRadius: 18,
                                      spreadRadius: -4,
                                    ),
                                  ],
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  initials,
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 21,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.navyDeep,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                        height: 1.25,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      email,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 12.2,
                                        color: Colors.white.withValues(alpha: 0.76),
                                      ),
                                    ),
                                    if (phone.isNotEmpty) ...<Widget>[
                                      const SizedBox(height: 4),
                                      Row(
                                        children: <Widget>[
                                          Icon(
                                            Icons.phone_rounded,
                                            size: 12,
                                            color: Colors.white.withValues(alpha: 0.72),
                                          ),
                                          const SizedBox(width: 5),
                                          Expanded(
                                            child: Text(
                                              phone,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontFamily: 'Poppins',
                                                fontSize: 11.4,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.white.withValues(alpha: 0.82),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                    if (memberSince.isNotEmpty) ...<Widget>[
                                      const SizedBox(height: 7),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 9,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withValues(alpha: 0.10),
                                          borderRadius: BorderRadius.circular(100),
                                        ),
                                        child: Text(
                                          memberSince,
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 10.2,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white.withValues(alpha: 0.82),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              PressScale(
                                key: const Key('edit_profile_button'),
                                onTap: () => Navigator.of(context)
                                    .pushNamed(AppRoutes.editProfile),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 9,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Colors.white.withValues(alpha: 0.2),
                                    ),
                                  ),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: <Widget>[
                                      Icon(
                                        Icons.edit_rounded,
                                        size: 15,
                                        color: AppColors.goldLight,
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        'Edit',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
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
              const SizedBox(height: 12),

              // Mini stats.
              FadeSlideIn(
                delay: const Duration(milliseconds: 90),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: _MiniStat(
                        value: '${progress.viewedTermCount}',
                        label: 'Terms read',
                        icon: Icons.menu_book_rounded,
                        color: readableAccent(context, AppColors.goldDark),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _MiniStat(
                        value: '${progress.savedItemsCount}',
                        label: 'Saved',
                        icon: Icons.bookmark_rounded,
                        color: readableAccent(context, AppColors.royal),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _MiniStat(
                        value: '${progress.progressPercent}%',
                        label: 'Progress',
                        icon: Icons.insights_rounded,
                        color: readableAccent(context, AppColors.teal),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Appearance.
              FadeSlideIn(
                delay: const Duration(milliseconds: 130),
                child: const SectionHeader(
                  title: 'Appearance',
                  subtitle: 'Choose the look that feels best for your eyes.',
                ),
              ),
              const SizedBox(height: 10),
              FadeSlideIn(
                delay: const Duration(milliseconds: 150),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: _ThemeOption(
                        key: const Key('theme_light'),
                        label: 'Light',
                        icon: Icons.light_mode_rounded,
                        selected: settings.themeMode == ThemeMode.light,
                        onTap: () => settings.setThemeMode(ThemeMode.light),
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: _ThemeOption(
                        key: const Key('theme_dark'),
                        label: 'Dark',
                        icon: Icons.dark_mode_rounded,
                        selected: settings.themeMode == ThemeMode.dark,
                        onTap: () => settings.setThemeMode(ThemeMode.dark),
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: _ThemeOption(
                        key: const Key('theme_system'),
                        label: 'System',
                        icon: Icons.settings_suggest_rounded,
                        selected: settings.themeMode == ThemeMode.system,
                        onTap: () => settings.setThemeMode(ThemeMode.system),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Notifications.
              FadeSlideIn(
                delay: const Duration(milliseconds: 180),
                child: const SectionHeader(
                  title: 'Notifications',
                  subtitle: 'In-app reminders and learning nudges.',
                ),
              ),
              const SizedBox(height: 10),
              FadeSlideIn(
                delay: const Duration(milliseconds: 200),
                child: AppCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  radius: 22,
                  child: Column(
                    children: <Widget>[
                      _SwitchRow(
                        icon: Icons.quiz_rounded,
                        color: readableAccent(context, AppColors.royal),
                        title: 'Quiz reminders',
                        subtitle: 'Nudge me to revisit the quiz and beat my score.',
                        switchKey: const Key('notify_quiz_switch'),
                        value: settings.quizReminders,
                        onChanged: settings.setQuizReminders,
                      ),
                      Divider(height: 1, color: palette.border),
                      _SwitchRow(
                        icon: Icons.auto_awesome_rounded,
                        color: readableAccent(context, AppColors.goldDark),
                        title: 'New term alerts',
                        subtitle: 'Tell me when new glossary terms are added.',
                        switchKey: const Key('notify_new_terms_switch'),
                        value: settings.newTermAlerts,
                        onChanged: settings.setNewTermAlerts,
                      ),
                      Divider(height: 1, color: palette.border),
                      _SwitchRow(
                        icon: Icons.mark_email_read_rounded,
                        color: readableAccent(context, AppColors.teal),
                        title: 'Weekly learning summary',
                        subtitle: 'A gentle weekly recap of what I explored.',
                        switchKey: const Key('notify_weekly_switch'),
                        value: settings.weeklySummary,
                        onChanged: settings.setWeeklySummary,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Shortcuts.
              FadeSlideIn(
                delay: const Duration(milliseconds: 230),
                child: const SectionHeader(
                  title: 'Your learning',
                  subtitle: 'Jump straight to the details that matter.',
                ),
              ),
              const SizedBox(height: 10),
              FadeSlideIn(
                delay: const Duration(milliseconds: 250),
                child: AppCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 4,
                  ),
                  radius: 22,
                  child: Column(
                    children: <Widget>[
                      _LinkRow(
                        key: const Key('profile_progress_link'),
                        icon: Icons.insights_rounded,
                        color: readableAccent(context, AppColors.goldDark),
                        title: 'Progress & achievements',
                        subtitle:
                            '${progress.progressPercent}% complete  •  ${progress.unlockedAchievements} badges',
                        onTap: () => Navigator.of(context)
                            .pushNamed(AppRoutes.progress),
                      ),
                      Divider(height: 1, color: palette.border),
                      _LinkRow(
                        key: const Key('profile_saved_link'),
                        icon: Icons.bookmark_rounded,
                        color: readableAccent(context, AppColors.royal),
                        title: 'Saved bookmarks',
                        subtitle:
                            '${progress.savedItemsCount} ${progress.savedItemsCount == 1 ? 'item' : 'items'} on your shelf',
                        onTap: () => onNavigateTab(3),
                      ),
                      Divider(height: 1, color: palette.border),
                      _LinkRow(
                        key: const Key('profile_glossary_link'),
                        icon: Icons.menu_book_rounded,
                        color: readableAccent(context, AppColors.teal),
                        title: 'Explore the glossary',
                        subtitle: 'Search and browse 130+ work terms',
                        onTap: () => onNavigateTab(1),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // About.
              FadeSlideIn(
                delay: const Duration(milliseconds: 280),
                child: AppCard(
                  padding: const EdgeInsets.all(18),
                  radius: 22,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          const WorkTermsLogo(size: 40, showGlow: false),
                          const SizedBox(width: 11),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                const AppWordmark(fontSize: 15, letterSpacing: 2.2),
                                const SizedBox(height: 2),
                                Text(
                                  'Version 1.0.0  •  Works offline',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 10.4,
                                    fontWeight: FontWeight.w500,
                                    color: palette.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'WORKTERMS is a plain-language learning guide to employment terms, employee rights, employer responsibilities, work agreements and everyday workplace situations in India.',
                        style: context.textTheme.bodySmall?.copyWith(height: 1.6),
                      ),
                      const SizedBox(height: 9),
                      Container(
                        padding: const EdgeInsets.all(11),
                        decoration: BoxDecoration(
                          color: palette.surfaceAlt.withValues(alpha: 0.65),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Icon(
                              Icons.info_outline_rounded,
                              size: 15,
                              color: palette.textMuted,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Educational content only — not legal advice. Laws and contracts change, so confirm details for your specific situation with a qualified professional.',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 10.9,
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
              const ApkDownloadButton(topSpacing: 16),
              const SizedBox(height: 22),

              // Logout.
              PressScale(
                key: const Key('logout_button'),
                onTap: () => _confirmLogout(context),
                child: Container(
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: palette.danger.withValues(alpha: context.isDark ? 0.14 : 0.07),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: palette.danger.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(Icons.logout_rounded, size: 19, color: palette.danger),
                      const SizedBox(width: 8),
                      Text(
                        'Log out',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: palette.danger,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Center(
                child: Text(
                  'Understand Your Work, Know Your Rights',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.8,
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

class _MiniStat extends StatelessWidget {
  const _MiniStat({
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
  });

  final String value;
  final String label;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 12),
      radius: 18,
      shadow: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, size: 18, color: color),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 18,
              fontWeight: FontWeight.w800,
              height: 1.1,
              color: palette.textPrimary,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10.4,
              fontWeight: FontWeight.w500,
              color: palette.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ThemeOption extends StatelessWidget {
  const _ThemeOption({
    super.key,
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color active =
        context.isDark ? AppColors.goldLight : AppColors.navy;
    return PressScale(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: selected
              ? palette.gold.withValues(alpha: context.isDark ? 0.16 : 0.14)
              : palette.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? palette.gold : palette.border,
            width: selected ? 1.6 : 1.1,
          ),
        ),
        child: Column(
          children: <Widget>[
            Icon(icon, size: 22, color: selected ? active : palette.textSecondary),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? active : palette.textSecondary,
              ),
            ),
            const SizedBox(height: 5),
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              width: selected ? 18 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: selected ? palette.gold : palette.border,
                borderRadius: BorderRadius.circular(100),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.switchKey,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final Key switchKey;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: <Widget>[
          IconTile(icon: icon, color: color, size: 38, iconSize: 19, radius: 12),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: palette.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.8,
                    height: 1.45,
                    color: palette.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Switch(
            key: switchKey,
            value: value,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _LinkRow extends StatelessWidget {
  const _LinkRow({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return PressScale(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 11),
        child: Row(
          children: <Widget>[
            IconTile(icon: icon, color: color, size: 38, iconSize: 19, radius: 12),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    title,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: palette.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10.8,
                      color: palette.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: palette.textMuted),
          ],
        ),
      ),
    );
  }
}
