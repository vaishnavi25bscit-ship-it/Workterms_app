import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_colors.dart';
import 'common_widgets.dart';

/// Rich gradient hero used at the top of every detail page.
class DetailHero extends StatelessWidget {
  const DetailHero({
    super.key,
    required this.accent,
    required this.title,
    this.eyebrow,
    this.subtitle,
    this.icon,
    this.trailing,
    this.child,
    this.showBack = true,
    this.bottomPadding = 26,
  });

  final Color accent;
  final String title;
  final String? eyebrow;
  final String? subtitle;
  final IconData? icon;
  final Widget? trailing;
  final Widget? child;
  final bool showBack;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    final Color top = Color.lerp(accent, AppColors.navy, 0.38)!;
    final Color mid = Color.lerp(accent, AppColors.navy, 0.66)!;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: AppColors.navyDeep,
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[top, mid, AppColors.navyDeep],
          ),
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(32),
          ),
        ),
        child: Stack(
          children: <Widget>[
            Positioned(
              top: -80,
              right: -60,
              child: _HeroCircle(
                size: 210,
                color: Colors.white.withValues(alpha: 0.06),
              ),
            ),
            Positioned(
              bottom: -90,
              left: -50,
              child: _HeroCircle(
                size: 190,
                color: AppColors.gold.withValues(alpha: 0.10),
              ),
            ),
            Positioned(
              right: 42,
              bottom: 26,
              child: _HeroCircle(
                size: 14,
                color: AppColors.gold.withValues(alpha: 0.35),
              ),
            ),
            SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 10, 20, bottomPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        if (showBack)
                          _GlassIconButton(
                            key: const Key('detail_back'),
                            icon: Icons.arrow_back_rounded,
                            tooltip: 'Back',
                            onTap: () => Navigator.of(context).maybePop(),
                          ),
                        const Spacer(),
                        ?trailing,
                      ],
                    ),
                    const SizedBox(height: 18),
                    if (eyebrow != null) ...<Widget>[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.14),
                          ),
                        ),
                        child: Text(
                          eyebrow!.toUpperCase(),
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.1,
                            color: AppColors.goldLight,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                    ],
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        if (icon != null) ...<Widget>[
                          Container(
                            width: 54,
                            height: 54,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.13),
                              borderRadius: BorderRadius.circular(17),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.18),
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Icon(icon, color: AppColors.goldLight, size: 28),
                          ),
                          const SizedBox(width: 14),
                        ],
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(top: icon != null ? 1 : 0),
                            child: Text(
                              title,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                height: 1.22,
                                letterSpacing: -0.4,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (subtitle != null) ...<Widget>[
                      const SizedBox(height: 12),
                      Text(
                        subtitle!,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w400,
                          height: 1.6,
                          color: Colors.white.withValues(alpha: 0.80),
                        ),
                      ),
                    ],
                    if (child != null) ...<Widget>[
                      const SizedBox(height: 16),
                      child!,
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlassIconButton extends StatelessWidget {
  const _GlassIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback onTap;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final Widget button = PressScale(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.13),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: 0.20)),
        ),
        alignment: Alignment.center,
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip!, child: button);
  }
}

class _HeroCircle extends StatelessWidget {
  const _HeroCircle({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}

/// Standard back button row for pushed sub-screens that don't use a hero.
class SubScreenAppBar extends StatelessWidget {
  const SubScreenAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Row(
        children: <Widget>[
          _SurfaceBackButton(onTap: () => Navigator.of(context).maybePop()),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.titleLarge,
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: palette.textMuted,
                    ),
                  ),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

class _SurfaceBackButton extends StatelessWidget {
  const _SurfaceBackButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return PressScale(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: palette.surface,
          shape: BoxShape.circle,
          border: Border.all(color: palette.border),
        ),
        alignment: Alignment.center,
        child: Icon(Icons.arrow_back_rounded, size: 20, color: palette.textPrimary),
      ),
    );
  }
}
