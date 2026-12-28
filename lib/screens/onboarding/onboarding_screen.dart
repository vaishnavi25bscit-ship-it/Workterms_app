import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/apk_download_button.dart';
import '../../core/widgets/app_buttons.dart';
import '../../core/widgets/app_logo.dart';
import '../../data/onboarding_data.dart';
import '../../services/auth_service.dart';
import '../../services/settings_service.dart';

/// Three-page onboarding introducing terms, rights and career tools.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _index = 0;
  bool _finishing = false;

  bool get _isLast => _index == onboardingPages.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    if (_finishing) return;
    setState(() => _finishing = true);
    final SettingsService settings = context.read<SettingsService>();
    final AuthService auth = context.read<AuthService>();
    await settings.completeOnboarding();
    if (!mounted) return;
    final String target = auth.isAuthenticated
        ? AppRoutes.home
        : AppRoutes.login;
    Navigator.of(context)
        .pushNamedAndRemoveUntil(target, (Route<dynamic> _) => false);
  }

  void _next() {
    if (_isLast) {
      _finish();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final OnboardingPageData data = onboardingPages[_index];
    final Color accent = data.accent;

    return Scaffold(
      body: Stack(
        children: <Widget>[
          Positioned(
            top: -130,
            right: -110,
            child: _SoftCircle(
              size: 320,
              color: accent.withValues(alpha: context.isDark ? 0.20 : 0.14),
            ),
          ),
          Positioned(
            bottom: -140,
            left: -120,
            child: _SoftCircle(
              size: 300,
              color: palette.navy.withValues(
                alpha: context.isDark ? 0.35 : 0.06,
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 12, 4),
                  child: Row(
                    children: <Widget>[
                      const BrandLockup(
                        logoSize: 34,
                        fontSize: 15,
                        axis: Axis.horizontal,
                      ),
                      const Spacer(),
                      TextButton(
                        key: const Key('onboarding_skip'),
                        onPressed: _finishing ? null : _finish,
                        child: Text(
                          'Skip',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: palette.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: onboardingPages.length,
                    onPageChanged: (int value) =>
                        setState(() => _index = value),
                    itemBuilder: (BuildContext context, int index) {
                      return _OnboardingPageView(
                        data: onboardingPages[index],
                        index: index,
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 4, 22, 14),
                  child: Row(
                    children: <Widget>[
                      Row(
                        children: List<Widget>.generate(
                          onboardingPages.length,
                          (int i) => AnimatedContainer(
                            duration: const Duration(milliseconds: 280),
                            curve: Curves.easeOutCubic,
                            margin: const EdgeInsets.only(right: 7),
                            width: i == _index ? 30 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: i == _index
                                  ? AppColors.gold
                                  : palette.border,
                              borderRadius: BorderRadius.circular(100),
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      PrimaryButton(
                        key: Key(
                          _isLast
                              ? 'onboarding_get_started'
                              : 'onboarding_next',
                        ),
                        label: _isLast ? 'Get Started' : 'Next',
                        expand: false,
                        height: 52,
                        trailingIcon: _isLast
                            ? Icons.rocket_launch_rounded
                            : Icons.arrow_forward_rounded,
                        isLoading: _finishing,
                        onPressed: _finishing ? null : _next,
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.fromLTRB(22, 2, 22, 6),
                  child: ApkDownloadButton(),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    'Educational guide  •  Not legal advice',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10.5,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.2,
                      color: palette.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SoftCircle extends StatelessWidget {
  const _SoftCircle({required this.size, required this.color});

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

class _OnboardingPageView extends StatelessWidget {
  const _OnboardingPageView({required this.data, required this.index});

  final OnboardingPageData data;
  final int index;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool wide =
            constraints.maxWidth >= 820 && constraints.maxHeight >= 520;
        final bool compact = constraints.maxHeight < 560;

        // Desktop / tablet: one editorial panel with artwork on the left and
        // the story on the right.
        if (wide) {
          final double panelHeight = math
              .min(constraints.maxHeight - 8, 600.0)
              .toDouble();
          final double artHeight = math.max(300.0, panelHeight - 86);
          return Center(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 4),
              child: _OnboardingPanel(
                height: panelHeight,
                child: Row(
                  children: <Widget>[
                    Expanded(
                      flex: 11,
                      child: _ArtworkStage(
                        data: data,
                        index: index,
                        height: artHeight,
                        radius: 30,
                      ),
                    ),
                    const SizedBox(width: 34),
                    Expanded(
                      flex: 10,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 14),
                        child: _OnboardingCopy(
                          data: data,
                          index: index,
                          centered: false,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        // Phones: vertically centred stage + story, scrolls on short screens.
        final double artHeight = compact
            ? 190.0
            : (constraints.maxWidth >= 600 ? 318.0 : 252.0);
        final double verticalPadding = compact ? 4 : 10;
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(20, verticalPadding, 20, 8),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: math.max(
                0,
                constraints.maxHeight - verticalPadding - 8,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                _ArtworkStage(
                  data: data,
                  index: index,
                  height: artHeight,
                  radius: 30,
                ),
                SizedBox(height: compact ? 14 : 22),
                _OnboardingCopy(data: data, index: index, centered: true),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Rounded tinted stage that frames each onboarding illustration.
class _ArtworkStage extends StatelessWidget {
  const _ArtworkStage({
    required this.data,
    required this.index,
    required this.height,
    required this.radius,
  });

  final OnboardingPageData data;
  final int index;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color accent = data.accent;
    return Container(
      width: double.infinity,
      height: height + 28,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color.lerp(palette.surface, accent, context.isDark ? 0.13 : 0.06)!,
            Color.lerp(
              palette.surfaceAlt,
              accent,
              context.isDark ? 0.07 : 0.035,
            )!,
          ],
        ),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: accent.withValues(alpha: context.isDark ? 0.32 : 0.22),
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: palette.shadow,
            blurRadius: 30,
            offset: const Offset(0, 16),
            spreadRadius: -12,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Stack(
          children: <Widget>[
            Positioned(
              top: -62,
              right: -48,
              child: _SoftCircle(
                size: 176,
                color: accent.withValues(alpha: context.isDark ? 0.16 : 0.10),
              ),
            ),
            Positioned(
              bottom: -64,
              left: -36,
              child: _SoftCircle(
                size: 144,
                color: AppColors.gold.withValues(
                  alpha: context.isDark ? 0.10 : 0.09,
                ),
              ),
            ),
            Center(
              child: _OnboardingArtwork(
                data: data,
                index: index,
                height: height,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Premium framed surface used for the wide onboarding layout.
class _OnboardingPanel extends StatelessWidget {
  const _OnboardingPanel({required this.height, required this.child});

  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return Container(
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            palette.surface,
            Color.lerp(palette.surface, palette.surfaceAlt, 0.72)!,
          ],
        ),
        borderRadius: BorderRadius.circular(36),
        border: Border.all(
          color: AppColors.gold.withValues(alpha: context.isDark ? 0.38 : 0.30),
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: palette.shadow,
            blurRadius: 46,
            offset: const Offset(0, 24),
            spreadRadius: -18,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(36),
        child: Stack(
          children: <Widget>[
            Positioned(
              top: -130,
              right: -90,
              child: _SoftCircle(
                size: 320,
                color: AppColors.gold.withValues(alpha: 0.08),
              ),
            ),
            Positioned(
              bottom: -120,
              left: -80,
              child: _SoftCircle(
                size: 260,
                color: palette.navy.withValues(
                  alpha: context.isDark ? 0.25 : 0.045,
                ),
              ),
            ),
            Padding(padding: const EdgeInsets.all(30), child: child),
          ],
        ),
      ),
    );
  }
}

class _OnboardingCopy extends StatelessWidget {
  const _OnboardingCopy({
    required this.data,
    required this.index,
    required this.centered,
  });

  final OnboardingPageData data;
  final int index;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color labelColor = data.accent == AppColors.gold
        ? (context.isDark ? AppColors.goldLight : const Color(0xFF8A6D12))
        : data.accent;

    return Column(
      crossAxisAlignment: centered
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: labelColor.withValues(alpha: context.isDark ? 0.2 : 0.1),
            borderRadius: BorderRadius.circular(100),
          ),
          child: Text(
            'STEP ${index + 1} OF ${onboardingPages.length}',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
              color: labelColor,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          data.title,
          textAlign: centered ? TextAlign.center : TextAlign.start,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: centered ? 27 : 33,
            fontWeight: FontWeight.w800,
            height: 1.2,
            letterSpacing: -0.6,
            color: palette.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          data.description,
          textAlign: centered ? TextAlign.center : TextAlign.start,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: centered ? 13.8 : 15,
            fontWeight: FontWeight.w400,
            height: 1.65,
            color: palette.textSecondary,
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          alignment: centered ? WrapAlignment.center : WrapAlignment.start,
          spacing: 8,
          runSpacing: 8,
          children: data.chips
              .map(
                (String chip) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 7,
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
                        Icons.check_circle_rounded,
                        size: 14,
                        color: labelColor,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        chip,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: palette.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _OnboardingArtwork extends StatelessWidget {
  const _OnboardingArtwork({
    required this.data,
    required this.index,
    required this.height,
  });

  final OnboardingPageData data;
  final int index;
  final double height;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color accent = data.accent;
    final bool accentIsGold = accent == AppColors.gold;
    final Color iconAccent = accentIsGold
        ? (context.isDark ? AppColors.goldLight : const Color(0xFF9A7A16))
        : accent;

    return SizedBox(
      height: height,
      width: double.infinity,
      child: Center(
        child: SizedBox(
          width: math.min(350, height * 1.36),
          height: height,
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints c) {
              final double w = c.maxWidth;
              final double h = c.maxHeight;

              return TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: 1),
                duration: const Duration(milliseconds: 850),
                curve: Curves.easeOutCubic,
                builder: (BuildContext context, double t, Widget? _) {
                  final double rise = (1 - t) * 18;
                  final double drift = (1 - t) * 12;

                  Widget badge(IconData icon, double size) {
                    return Container(
                      width: size,
                      height: size,
                      decoration: BoxDecoration(
                        color: palette.surface,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: accent.withValues(alpha: 0.38),
                          width: 1.2,
                        ),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: palette.shadow,
                            blurRadius: 20,
                            offset: const Offset(0, 9),
                            spreadRadius: -5,
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: Icon(icon, color: iconAccent, size: size * 0.44),
                    );
                  }

                  return Stack(
                    alignment: Alignment.center,
                    children: <Widget>[
                      // Soft halo.
                      Container(
                        width: h * 0.86,
                        height: h * 0.86,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: <Color>[
                              accent.withValues(
                                alpha: context.isDark ? 0.26 : 0.20,
                              ),
                              accent.withValues(alpha: 0.04),
                            ],
                          ),
                          border: Border.all(
                            color: accent.withValues(alpha: 0.18),
                            width: 1.2,
                          ),
                        ),
                      ),
                      Container(
                        width: h * 0.64,
                        height: h * 0.64,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: accent.withValues(alpha: 0.20),
                            width: 1.2,
                          ),
                        ),
                      ),
                      // Secondary card peeking out behind.
                      Positioned(
                        right: w * 0.20,
                        top: h * 0.16,
                        child: Transform.translate(
                          offset: Offset(0, -drift * 0.6),
                          child: Transform.rotate(
                            angle: 0.14,
                            child: Container(
                              width: h * 0.34,
                              height: h * 0.44,
                              decoration: BoxDecoration(
                                color: palette.surfaceAlt,
                                borderRadius: BorderRadius.circular(h * 0.07),
                                border: Border.all(
                                  color: accent.withValues(alpha: 0.26),
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: <Widget>[
                                  Icon(
                                    data.floatingIcons[1],
                                    color: iconAccent.withValues(alpha: 0.55),
                                    size: h * 0.085,
                                  ),
                                  SizedBox(height: h * 0.03),
                                  _Bar(width: h * 0.17, height: h * 0.026),
                                  SizedBox(height: h * 0.022),
                                  _Bar(width: h * 0.11, height: h * 0.026),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Main document card.
                      Positioned(
                        left: w * 0.20,
                        child: Transform.translate(
                          offset: Offset(0, rise),
                          child: Transform.rotate(
                            angle: -0.06,
                            child: Container(
                              width: h * 0.43,
                              height: h * 0.56,
                              padding: EdgeInsets.all(h * 0.045),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: <Color>[
                                    Color(0xFF0A1D3F),
                                    Color(0xFF1B4B8F),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(h * 0.075),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.14),
                                ),
                                boxShadow: <BoxShadow>[
                                  BoxShadow(
                                    color: AppColors.navyDeep.withValues(
                                      alpha: 0.32,
                                    ),
                                    blurRadius: 28,
                                    offset: Offset(0, h * 0.05),
                                    spreadRadius: -6,
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Container(
                                    width: h * 0.19,
                                    height: h * 0.19,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(
                                        alpha: 0.10,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        h * 0.05,
                                      ),
                                      border: Border.all(
                                        color: AppColors.gold.withValues(
                                          alpha: 0.35,
                                        ),
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    child: Icon(
                                      data.icon,
                                      color: AppColors.goldLight,
                                      size: h * 0.105,
                                    ),
                                  ),
                                  SizedBox(height: h * 0.065),
                                  _Bar(
                                    width: h * 0.25,
                                    height: h * 0.032,
                                    color: Colors.white.withValues(alpha: 0.88),
                                  ),
                                  SizedBox(height: h * 0.035),
                                  _Bar(
                                    width: h * 0.22,
                                    height: h * 0.024,
                                    color: Colors.white.withValues(alpha: 0.42),
                                  ),
                                  SizedBox(height: h * 0.024),
                                  _Bar(
                                    width: h * 0.17,
                                    height: h * 0.024,
                                    color: Colors.white.withValues(alpha: 0.42),
                                  ),
                                  const Spacer(),
                                  Row(
                                    children: <Widget>[
                                      Container(
                                        width: h * 0.10,
                                        height: h * 0.032,
                                        decoration: BoxDecoration(
                                          color: AppColors.gold,
                                          borderRadius: BorderRadius.circular(
                                            50,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Container(
                                        width: h * 0.06,
                                        height: h * 0.032,
                                        decoration: BoxDecoration(
                                          color: Colors.white.withValues(
                                            alpha: 0.24,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            50,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Floating icon badges.
                      Positioned(
                        left: w * 0.06,
                        top: h * 0.10,
                        child: Transform.translate(
                          offset: Offset(0, -drift),
                          child: badge(data.floatingIcons[0], h * 0.185),
                        ),
                      ),
                      Positioned(
                        right: w * 0.05,
                        top: h * 0.20,
                        child: Transform.translate(
                          offset: Offset(0, drift * 0.8),
                          child: badge(data.floatingIcons[1], h * 0.16),
                        ),
                      ),
                      Positioned(
                        left: w * 0.09,
                        bottom: h * 0.10,
                        child: Transform.translate(
                          offset: Offset(0, drift * 0.9),
                          child: badge(data.floatingIcons[2], h * 0.17),
                        ),
                      ),
                      Positioned(
                        right: w * 0.08,
                        bottom: h * 0.07,
                        child: Transform.translate(
                          offset: Offset(0, -drift * 0.7),
                          child: Container(
                            width: h * 0.24,
                            height: h * 0.095,
                            decoration: BoxDecoration(
                              color: palette.surface,
                              borderRadius: BorderRadius.circular(100),
                              border: Border.all(
                                color: accent.withValues(alpha: 0.32),
                              ),
                              boxShadow: <BoxShadow>[
                                BoxShadow(
                                  color: palette.shadow,
                                  blurRadius: 16,
                                  offset: const Offset(0, 7),
                                  spreadRadius: -5,
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Icon(
                                  Icons.verified_rounded,
                                  color: iconAccent,
                                  size: h * 0.065,
                                ),
                                SizedBox(width: h * 0.025),
                                Container(
                                  width: h * 0.09,
                                  height: h * 0.026,
                                  decoration: BoxDecoration(
                                    color: palette.textMuted.withValues(
                                      alpha: 0.5,
                                    ),
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: w * 0.22,
                        top: h * 0.01,
                        child: Icon(
                          Icons.auto_awesome_rounded,
                          color: accentIsGold
                              ? AppColors.gold
                              : accent.withValues(alpha: 0.75),
                          size: h * 0.07,
                        ),
                      ),
                      Positioned(
                        left: w * 0.22,
                        bottom: h * 0.005,
                        child: Icon(
                          Icons.auto_awesome_rounded,
                          color: accent.withValues(alpha: 0.55),
                          size: h * 0.05,
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({required this.width, required this.height, this.color});

  final double width;
  final double height;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color ?? context.palette.border,
        borderRadius: BorderRadius.circular(50),
      ),
    );
  }
}
