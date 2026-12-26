import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_buttons.dart';
import '../../core/widgets/app_logo.dart';

/// Lets auth screens adapt their content when [AuthShell] switches to the
/// split-screen desktop layout.
class AuthLayoutScope extends InheritedWidget {
  const AuthLayoutScope({super.key, required this.wide, required super.child});

  final bool wide;

  static bool isWide(BuildContext context) {
    return context
            .dependOnInheritedWidgetOfExactType<AuthLayoutScope>()
            ?.wide ??
        false;
  }

  @override
  bool updateShouldNotify(AuthLayoutScope oldWidget) => oldWidget.wide != wide;
}

/// Shared background + responsive container for login and registration.
///
/// On phones the form sits inside a floating card. On wide screens it becomes
/// a split-screen: an editorial navy brand panel on the left and the form on
/// the right surface.
class AuthShell extends StatelessWidget {
  const AuthShell({
    super.key,
    required this.child,
    this.showBack = false,
    this.maxWidth = 470,
    this.aside,
  });

  final Widget child;
  final bool showBack;
  final double maxWidth;
  final Widget? aside;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return Scaffold(
      backgroundColor: palette.background,
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final bool wide =
              aside != null &&
              constraints.maxWidth >= 1040 &&
              constraints.maxHeight >= 640;

          final Widget content = wide
              ? _buildSplit(context, palette, constraints)
              : _buildCompact(context, palette);

          return AuthLayoutScope(wide: wide, child: content);
        },
      ),
    );
  }

  Widget _buildCompact(BuildContext context, AppPalette palette) {
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        Positioned(
          top: -160,
          right: -120,
          child: _Circle(
            size: 350,
            color: AppColors.gold.withValues(
              alpha: context.isDark ? 0.13 : 0.11,
            ),
          ),
        ),
        Positioned(
          bottom: -170,
          left: -140,
          child: _Circle(
            size: 360,
            color: palette.navy.withValues(
              alpha: context.isDark ? 0.45 : 0.055,
            ),
          ),
        ),
        Positioned(
          top: 112,
          left: -52,
          child: _Ring(
            size: 112,
            color: AppColors.gold.withValues(alpha: 0.18),
          ),
        ),
        Positioned(
          bottom: 118,
          right: -34,
          child: _Ring(size: 92, color: palette.navy.withValues(alpha: 0.10)),
        ),
        SafeArea(
          child: Center(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
                  decoration: BoxDecoration(
                    color: palette.surface,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: palette.border.withValues(alpha: 0.9),
                    ),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: palette.shadow,
                        blurRadius: 38,
                        offset: const Offset(0, 20),
                        spreadRadius: -14,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      if (showBack)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: CircleIconButton(
                              key: const Key('auth_back'),
                              icon: Icons.arrow_back_rounded,
                              tooltip: 'Back',
                              onTap: () => Navigator.of(context).maybePop(),
                            ),
                          ),
                        ),
                      child,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSplit(
    BuildContext context,
    AppPalette palette,
    BoxConstraints constraints,
  ) {
    final double panelHeight = math.min(
      math.max(constraints.maxHeight - 56, 560.0),
      760.0,
    );

    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        Positioned(
          top: -170,
          right: -130,
          child: _Circle(
            size: 390,
            color: AppColors.gold.withValues(alpha: 0.10),
          ),
        ),
        Positioned(
          bottom: -190,
          left: -150,
          child: _Circle(
            size: 420,
            color: palette.navy.withValues(alpha: 0.05),
          ),
        ),
        SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(26),
              child: Container(
                height: panelHeight,
                constraints: const BoxConstraints(maxWidth: 1160),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(34),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: AppColors.navyDeep.withValues(alpha: 0.20),
                      blurRadius: 56,
                      offset: const Offset(0, 28),
                      spreadRadius: -20,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(34),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Expanded(
                        flex: 11,
                        child: aside ?? const SizedBox.shrink(),
                      ),
                      Expanded(
                        flex: 10,
                        child: ColoredBox(
                          color: palette.surface,
                          child: LayoutBuilder(
                            builder:
                                (BuildContext context, BoxConstraints pane) {
                                  return SingleChildScrollView(
                                    physics: const BouncingScrollPhysics(),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 42,
                                      vertical: 34,
                                    ),
                                    child: ConstrainedBox(
                                      constraints: BoxConstraints(
                                        minHeight: math.max(
                                          0,
                                          pane.maxHeight - 68,
                                        ),
                                      ),
                                      child: Center(
                                        child: ConstrainedBox(
                                          constraints: const BoxConstraints(
                                            maxWidth: 400,
                                          ),
                                          child: child,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Editorial navy panel shown beside the form on wide screens.
class AuthShowcase extends StatelessWidget {
  const AuthShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color(0xFF06142C),
            Color(0xFF0A1D3F),
            Color(0xFF17407A),
          ],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          const CustomPaint(painter: _ShowcaseBackdropPainter()),
          SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(40, 36, 38, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const BrandLockup(
                  logoSize: 42,
                  fontSize: 18,
                  axis: Axis.horizontal,
                  light: true,
                ),
                const SizedBox(height: 34),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.gold.withValues(alpha: 0.13),
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(
                      color: AppColors.gold.withValues(alpha: 0.36),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: AppColors.goldLight,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'WORKPLACE CLARITY, SIMPLIFIED',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 9.6,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.25,
                          color: AppColors.goldLight,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Your work,\nfinally made clear.',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 39,
                    fontWeight: FontWeight.w800,
                    height: 1.12,
                    letterSpacing: -1.0,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Plain-language answers on employment terms, employee rights and employer duties — built for every Indian workplace.',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13.2,
                    fontWeight: FontWeight.w400,
                    height: 1.65,
                    color: Colors.white.withValues(alpha: 0.70),
                  ),
                ),
                const SizedBox(height: 24),
                const _ShowcaseFeature(
                  icon: Icons.menu_book_rounded,
                  title: '130+ terms, decoded',
                  description: 'Contracts, salaries, leave and policies in everyday language.',
                ),
                const SizedBox(height: 10),
                const _ShowcaseFeature(
                  icon: Icons.balance_rounded,
                  title: 'Rights & duties, side by side',
                  description: 'Know what you are entitled to and what employers must do.',
                ),
                const SizedBox(height: 10),
                const _ShowcaseFeature(
                  icon: Icons.shield_rounded,
                  title: 'Private by design',
                  description: 'Your progress stays on this device. No tracking, no ads.',
                ),
                const SizedBox(height: 22),
                Row(
                  children: <Widget>[
                    Icon(
                      Icons.lock_outline_rounded,
                      size: 14,
                      color: AppColors.goldLight.withValues(alpha: 0.85),
                    ),
                    const SizedBox(width: 7),
                    Text(
                      'Private  •  Offline  •  Secure',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 10.3,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.7,
                        color: Colors.white.withValues(alpha: 0.46),
                      ),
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

class _ShowcaseFeature extends StatelessWidget {
  const _ShowcaseFeature({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.085)),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.gold.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.gold.withValues(alpha: 0.26)),
            ),
            alignment: Alignment.center,
            child: Icon(icon, size: 19, color: AppColors.goldLight),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.6,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.8,
                    fontWeight: FontWeight.w400,
                    height: 1.42,
                    color: Colors.white.withValues(alpha: 0.55),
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

class _ShowcaseBackdropPainter extends CustomPainter {
  const _ShowcaseBackdropPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint hairline = Paint()
      ..color = Colors.white.withValues(alpha: 0.06)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;

    // Warm halo behind the headline.
    canvas.drawCircle(
      Offset(w * 0.16, h * 0.30),
      w * 0.55,
      Paint()
        ..shader =
            RadialGradient(
              colors: <Color>[
                AppColors.gold.withValues(alpha: 0.14),
                Colors.transparent,
              ],
            ).createShader(
              Rect.fromCircle(
                center: Offset(w * 0.16, h * 0.30),
                radius: w * 0.55,
              ),
            ),
    );

    // Orbital rings, bottom right and top left.
    final Offset lower = Offset(w * 0.98, h * 0.92);
    for (final double r in <double>[70, 130, 195, 260]) {
      canvas.drawCircle(lower, r, hairline);
    }
    canvas.drawArc(
      Rect.fromCircle(center: lower, radius: 130),
      2.7,
      1.05,
      false,
      Paint()
        ..color = AppColors.gold.withValues(alpha: 0.40)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.7
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawArc(
      Rect.fromCircle(center: lower, radius: 195),
      -0.45,
      0.6,
      false,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.16)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3
        ..strokeCap = StrokeCap.round,
    );

    final Offset upper = Offset(w * 0.02, h * 0.04);
    for (final double r in <double>[52, 96, 140]) {
      canvas.drawCircle(upper, r, hairline);
    }

    // Dotted texture, top right.
    final Paint dot = Paint()..color = Colors.white.withValues(alpha: 0.13);
    for (int row = 0; row < 6; row++) {
      for (int col = 0; col < 5; col++) {
        canvas.drawCircle(Offset(w - 28 - col * 14, 30 + row * 14), 1.5, dot);
      }
    }

    // Diagonal gold lines.
    final Paint goldLine = Paint()
      ..color = AppColors.gold.withValues(alpha: 0.30)
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    for (int i = 0; i < 4; i++) {
      final double x = w - 134 + i * 13;
      canvas.drawLine(
        Offset(x, 122 - i * 13),
        Offset(x + 26, 96 - i * 13),
        goldLine,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ShowcaseBackdropPainter oldDelegate) => false;
}

class _Circle extends StatelessWidget {
  const _Circle({required this.size, required this.color});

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

class _Ring extends StatelessWidget {
  const _Ring({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 1.4),
      ),
    );
  }
}

/// Small gold eyebrow label used above auth headings.
class AuthKicker extends StatelessWidget {
  const AuthKicker({super.key, required this.label, this.icon});

  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final Color accent = readableAccent(context, AppColors.goldDark);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.gold.withValues(alpha: context.isDark ? 0.16 : 0.13),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.32)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            Icon(icon, size: 13, color: accent),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 9.8,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.15,
              color: accent,
            ),
          ),
        ],
      ),
    );
  }
}

/// Inline error banner for failed authentication attempts.
class AuthErrorBanner extends StatelessWidget {
  const AuthErrorBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
      decoration: BoxDecoration(
        color: palette.dangerSoft,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: palette.danger.withValues(alpha: 0.28)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(
              Icons.error_outline_rounded,
              color: palette.danger,
              size: 19,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.3,
                fontWeight: FontWeight.w500,
                height: 1.45,
                color: context.isDark
                    ? const Color(0xFFFFB4AA)
                    : palette.danger,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Small privacy reassurance row used at the bottom of auth forms.
class AuthSecureNote extends StatelessWidget {
  const AuthSecureNote({super.key});

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: AppColors.gold.withValues(
              alpha: context.isDark ? 0.18 : 0.14,
            ),
            borderRadius: BorderRadius.circular(11),
          ),
          alignment: Alignment.center,
          child: Icon(
            Icons.shield_rounded,
            size: 17,
            color: readableAccent(context, AppColors.goldDark),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            'Your account stays on this device. Passwords are hashed with a unique salt and never stored as plain text.',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11.2,
              fontWeight: FontWeight.w400,
              height: 1.55,
              color: palette.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}
