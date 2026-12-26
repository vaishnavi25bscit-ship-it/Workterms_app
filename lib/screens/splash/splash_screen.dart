import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_logo.dart';
import '../../services/auth_service.dart';
import '../../services/settings_service.dart';

/// Cinematic brand splash. Plays a one-shot entrance, fills a gold progress
/// bar, then automatically routes to onboarding (first launch), home (signed
/// in) or login (returning, signed out).
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  /// How long the splash stays on screen before routing automatically.
  static const Duration holdDuration = Duration(milliseconds: 2800);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _emblemScale;
  late final Animation<double> _emblemFade;
  late final Animation<double> _emblemTurn;
  late final Animation<double> _wordmarkFade;
  late final Animation<double> _wordmarkSpacing;
  late final Animation<Offset> _wordmarkSlide;
  late final Animation<double> _taglineFade;
  late final Animation<Offset> _taglineSlide;
  late final Animation<double> _progress;
  late final Animation<double> _footerFade;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );

    _emblemFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.32, curve: Curves.easeOut),
    );
    _emblemScale = Tween<double>(begin: 0.62, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.58, curve: Curves.easeOutBack),
      ),
    );
    _emblemTurn = Tween<double>(begin: -0.34, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.62, curve: Curves.easeOutCubic),
      ),
    );

    _wordmarkFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.30, 0.62, curve: Curves.easeOut),
    );
    _wordmarkSlide =
        Tween<Offset>(begin: const Offset(0, 0.42), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.30, 0.68, curve: Curves.easeOutCubic),
          ),
        );
    _wordmarkSpacing = Tween<double>(begin: 9.0, end: 5.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.30, 0.78, curve: Curves.easeOutCubic),
      ),
    );

    _taglineFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.52, 0.82, curve: Curves.easeOut),
    );
    _taglineSlide =
        Tween<Offset>(begin: const Offset(0, 0.55), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.52, 0.86, curve: Curves.easeOutCubic),
          ),
        );

    _progress = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.14, 1.0, curve: Curves.easeInOutCubic),
    );
    _footerFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.68, 1.0, curve: Curves.easeOut),
    );

    _controller.forward();
    _timer = Timer(SplashScreen.holdDuration, _navigateNext);
  }

  void _navigateNext() {
    if (!mounted) return;
    final SettingsService settings = context.read<SettingsService>();
    final AuthService auth = context.read<AuthService>();

    final String target;
    if (!settings.onboardingCompleted) {
      target = AppRoutes.onboarding;
    } else if (auth.isAuthenticated) {
      target = AppRoutes.home;
    } else {
      target = AppRoutes.login;
    }

    Navigator.of(context)
        .pushNamedAndRemoveUntil(target, (Route<dynamic> _) => false);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size screen = MediaQuery.sizeOf(context);
    final bool compact = screen.height < 720;
    final bool wide = screen.width >= 1000;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: AppColors.navyDeep,
      ),
      child: Scaffold(
        backgroundColor: AppColors.navyDeep,
        body: DecoratedBox(
          decoration: const BoxDecoration(gradient: AppColors.splashGradient),
          child: Stack(
            fit: StackFit.expand,
            children: <Widget>[
              const CustomPaint(painter: _SplashBackdropPainter()),
              SafeArea(
                child: LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints c) {
                    final double shortSide = math.min(c.maxWidth, c.maxHeight);
                    final double logoSize = wide
                        ? (compact ? 104 : 126)
                        : (shortSide * 0.285).clamp(
                            88.0,
                            compact ? 104.0 : 126.0,
                          );
                    final double stageSize = logoSize * 2.08;
                    final double titleSize = wide
                        ? 40
                        : (compact ? 28 : (c.maxWidth < 370 ? 28 : 34));

                    return Column(
                      children: <Widget>[
                        Spacer(flex: compact ? 2 : 3),
                        _EmblemStage(
                          logoSize: logoSize,
                          stageSize: stageSize,
                          fade: _emblemFade,
                          scale: _emblemScale,
                          turn: _emblemTurn,
                          controller: _controller,
                        ),
                        SizedBox(height: compact ? 8 : 18),
                        AnimatedBuilder(
                          animation: _wordmarkSpacing,
                          builder: (BuildContext context, Widget? _) {
                            return FadeTransition(
                              opacity: _wordmarkFade,
                              child: SlideTransition(
                                position: _wordmarkSlide,
                                child: AppWordmark(
                                  light: true,
                                  fontSize: titleSize,
                                  letterSpacing: _wordmarkSpacing.value,
                                ),
                              ),
                            );
                          },
                        ),
                        SizedBox(height: compact ? 12 : 16),
                        _AnimatedRule(progress: _wordmarkFade),
                        SizedBox(height: compact ? 12 : 16),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: FadeTransition(
                            opacity: _taglineFade,
                            child: SlideTransition(
                              position: _taglineSlide,
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  'Understand Your Work, Know Your Rights',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: wide ? 17 : (compact ? 13 : 14.5),
                                    fontWeight: FontWeight.w500,
                                    height: 1.5,
                                    letterSpacing: 0.35,
                                    color: Colors.white.withValues(alpha: 0.9),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (!compact) ...<Widget>[
                          const SizedBox(height: 10),
                          FadeTransition(
                            opacity: _taglineFade,
                            child: Text(
                              'Your plain-language guide to fair workplaces',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: wide ? 12.5 : 11.5,
                                fontWeight: FontWeight.w400,
                                letterSpacing: 0.4,
                                color: Colors.white.withValues(alpha: 0.46),
                              ),
                            ),
                          ),
                        ],
                        Spacer(flex: compact ? 3 : 4),
                        _SplashLoader(progress: _progress, fade: _footerFade),
                        SizedBox(height: compact ? 18 : 26),
                        FadeTransition(
                          opacity: _footerFade,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(24, 0, 24, 18),
                            child: Column(
                              children: <Widget>[
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 7,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(
                                      alpha: 0.055,
                                    ),
                                    borderRadius: BorderRadius.circular(100),
                                    border: Border.all(
                                      color: Colors.white.withValues(
                                        alpha: 0.10,
                                      ),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: <Widget>[
                                      const Icon(
                                        Icons.verified_user_rounded,
                                        size: 13,
                                        color: AppColors.goldLight,
                                      ),
                                      const SizedBox(width: 7),
                                      Flexible(
                                        child: Text(
                                          'Private by design  •  Works offline',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          softWrap: false,
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: compact ? 9.8 : 10.5,
                                            fontWeight: FontWeight.w500,
                                            letterSpacing: 0.3,
                                            color: Colors.white.withValues(
                                              alpha: 0.68,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (!compact) ...<Widget>[
                                  const SizedBox(height: 14),
                                  Text(
                                    'WORKTERMS  •  v1.0.0',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 9.2,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 2.0,
                                      color: Colors.white.withValues(
                                        alpha: 0.30,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmblemStage extends StatelessWidget {
  const _EmblemStage({
    required this.logoSize,
    required this.stageSize,
    required this.fade,
    required this.scale,
    required this.turn,
    required this.controller,
  });

  final double logoSize;
  final double stageSize;
  final Animation<double> fade;
  final Animation<double> scale;
  final Animation<double> turn;
  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    final double orbit = logoSize * 1.74;

    return SizedBox(
      width: stageSize,
      height: stageSize,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          // Soft radial glow.
          Container(
            width: stageSize,
            height: stageSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: <Color>[
                  AppColors.gold.withValues(alpha: 0.20),
                  AppColors.gold.withValues(alpha: 0.06),
                  Colors.transparent,
                ],
                stops: const <double>[0.0, 0.46, 0.78],
              ),
            ),
          ),
          Container(
            width: logoSize * 1.94,
            height: logoSize * 1.94,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.07),
                width: 1.1,
              ),
            ),
          ),
          AnimatedBuilder(
            animation: controller,
            builder: (BuildContext context, Widget? child) {
              return Transform.rotate(
                angle: turn.value,
                child: Transform.scale(
                  scale: 0.82 + scale.value * 0.18,
                  child: CustomPaint(
                    size: Size.square(orbit),
                    painter: _OrbitPainter(progress: controller.value),
                  ),
                ),
              );
            },
          ),
          // Corner glints.
          Positioned(
            right: stageSize * 0.15,
            top: stageSize * 0.14,
            child: FadeTransition(opacity: fade, child: const _Glint(size: 16)),
          ),
          Positioned(
            left: stageSize * 0.16,
            bottom: stageSize * 0.17,
            child: FadeTransition(
              opacity: fade,
              child: _Glint(
                size: 10,
                color: AppColors.goldLight.withValues(alpha: 0.65),
              ),
            ),
          ),
          FadeTransition(
            opacity: fade,
            child: ScaleTransition(
              scale: scale,
              child: WorkTermsLogo(size: logoSize, showGlow: true),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrbitPainter extends CustomPainter {
  const _OrbitPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = size.center(Offset.zero);
    final double radius = size.shortestSide / 2;
    final Rect rect = Rect.fromCircle(center: center, radius: radius - 4);

    final Paint track = Paint()
      ..color = Colors.white.withValues(alpha: 0.07)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawCircle(center, radius - 4, track);

    final double sweep = 0.72 + progress * 0.5;
    final Paint arc = Paint()
      ..shader = SweepGradient(
        startAngle: -math.pi * 0.85,
        endAngle: math.pi * 1.15,
        colors: <Color>[
          Colors.transparent,
          AppColors.gold.withValues(alpha: 0.0),
          AppColors.goldLight.withValues(alpha: 0.85),
          AppColors.gold.withValues(alpha: 0.15),
          Colors.transparent,
        ],
        stops: const <double>[0.0, 0.10, 0.35, 0.55, 1.0],
        transform: const GradientRotation(-0.6),
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, -math.pi * 0.85, math.pi * 2 * sweep, false, arc);

    final double dotAngle = -math.pi * 0.25 + progress * 0.9;
    final Offset dot = Offset(
      center.dx + math.cos(dotAngle) * (radius - 4),
      center.dy + math.sin(dotAngle) * (radius - 4),
    );
    canvas.drawCircle(
      dot,
      8,
      Paint()..color = AppColors.gold.withValues(alpha: 0.18),
    );
    canvas.drawCircle(dot, 3.4, Paint()..color = AppColors.goldLight);

    final double innerDotAngle = dotAngle + math.pi;
    final Offset innerDot = Offset(
      center.dx + math.cos(innerDotAngle) * (radius - 4),
      center.dy + math.sin(innerDotAngle) * (radius - 4),
    );
    canvas.drawCircle(
      innerDot,
      2.2,
      Paint()..color = Colors.white.withValues(alpha: 0.5),
    );
  }

  @override
  bool shouldRepaint(covariant _OrbitPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

class _Glint extends StatelessWidget {
  const _Glint({required this.size, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Icon(
      Icons.auto_awesome_rounded,
      size: size,
      color: color ?? AppColors.goldLight.withValues(alpha: 0.82),
    );
  }
}

class _AnimatedRule extends StatelessWidget {
  const _AnimatedRule({required this.progress});

  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: progress,
      builder: (BuildContext context, Widget? _) {
        final double width = 34 * progress.value;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: width,
              height: 1.4,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: <Color>[
                    AppColors.gold.withValues(alpha: 0.0),
                    AppColors.gold.withValues(alpha: 0.85),
                  ],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.07),
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.gold.withValues(alpha: 0.38),
                ),
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.balance_rounded,
                size: 14,
                color: AppColors.goldLight,
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: width,
              height: 1.4,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: <Color>[
                    AppColors.gold.withValues(alpha: 0.85),
                    AppColors.gold.withValues(alpha: 0.0),
                  ],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SplashLoader extends StatelessWidget {
  const _SplashLoader({required this.progress, required this.fade});

  final Animation<double> progress;
  final Animation<double> fade;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fade,
      child: AnimatedBuilder(
        animation: progress,
        builder: (BuildContext context, Widget? _) {
          final double value = progress.value.clamp(0.0, 1.0);
          final String message = value < 0.55
              ? 'Preparing your workspace'
              : 'Loading terms, rights & duties';
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox(
                width: 196,
                height: 6,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: Stack(
                    fit: StackFit.expand,
                    children: <Widget>[
                      ColoredBox(color: Colors.white.withValues(alpha: 0.09)),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: FractionallySizedBox(
                          widthFactor: value,
                          child: const DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: <Color>[
                                  Color(0xFFF7E3A1),
                                  AppColors.gold,
                                ],
                              ),
                              borderRadius: BorderRadius.all(
                                Radius.circular(100),
                              ),
                              boxShadow: <BoxShadow>[
                                BoxShadow(
                                  color: Color(0x66D4AF37),
                                  blurRadius: 12,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                message,
                key: const Key('splash_status'),
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10.5,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.1,
                  color: Colors.white.withValues(alpha: 0.55),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Layered glows, legal-document rules and orbital arcs behind the splash.
class _SplashBackdropPainter extends CustomPainter {
  const _SplashBackdropPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    // Warm gold glow, top right.
    canvas.drawCircle(
      Offset(w * 0.96, h * 0.07),
      w * 0.56,
      Paint()
        ..shader =
            RadialGradient(
              colors: <Color>[
                AppColors.gold.withValues(alpha: 0.19),
                AppColors.gold.withValues(alpha: 0.04),
                Colors.transparent,
              ],
              stops: const <double>[0.0, 0.45, 1.0],
            ).createShader(
              Rect.fromCircle(
                center: Offset(w * 0.96, h * 0.07),
                radius: w * 0.56,
              ),
            ),
    );

    // Royal blue glow, bottom left.
    canvas.drawCircle(
      Offset(w * 0.02, h * 0.92),
      w * 0.62,
      Paint()
        ..shader =
            RadialGradient(
              colors: <Color>[
                AppColors.royal.withValues(alpha: 0.46),
                AppColors.royal.withValues(alpha: 0.10),
                Colors.transparent,
              ],
              stops: const <double>[0.0, 0.5, 1.0],
            ).createShader(
              Rect.fromCircle(
                center: Offset(w * 0.02, h * 0.92),
                radius: w * 0.62,
              ),
            ),
    );

    final Paint hairline = Paint()
      ..color = Colors.white.withValues(alpha: 0.055)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;

    // Architectural arcs, top left.
    final Offset topLeft = Offset(w * 0.06, h * 0.14);
    for (final double r in <double>[54, 108, 162]) {
      canvas.drawCircle(topLeft, r, hairline);
    }
    // Gold accent arc breaking the rings.
    canvas.drawArc(
      Rect.fromCircle(center: topLeft, radius: 108),
      -0.85,
      1.25,
      false,
      Paint()
        ..color = AppColors.gold.withValues(alpha: 0.42)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round,
    );

    // Orbital arcs, bottom right.
    final Offset bottomRight = Offset(w * 0.92, h * 0.80);
    for (final double r in <double>[70, 128, 190]) {
      canvas.drawCircle(bottomRight, r, hairline);
    }
    canvas.drawArc(
      Rect.fromCircle(center: bottomRight, radius: 128),
      2.4,
      0.95,
      false,
      Paint()
        ..color = AppColors.gold.withValues(alpha: 0.28)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..strokeCap = StrokeCap.round,
    );

    // A quiet dotted column on the right edge.
    final Paint dot = Paint()..color = Colors.white.withValues(alpha: 0.10);
    for (int row = 0; row < 7; row++) {
      for (int col = 0; col < 4; col++) {
        canvas.drawCircle(
          Offset(w - 26 - col * 14, h * 0.36 + row * 14),
          1.5,
          dot,
        );
      }
    }

    // Diagonal gold accent lines, upper right.
    final Paint line = Paint()
      ..color = AppColors.gold.withValues(alpha: 0.22)
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;
    for (int i = 0; i < 4; i++) {
      final double startX = w - 150 + i * 12;
      canvas.drawLine(
        Offset(startX, 34 - i * 12),
        Offset(startX + 26, 8 - i * 12),
        line,
      );
    }

    // Fine grid texture, very low contrast.
    final Paint grid = Paint()
      ..color = Colors.white.withValues(alpha: 0.018)
      ..strokeWidth = 1;
    const double step = 44;
    for (double x = step; x < w; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, h), grid);
    }
    for (double y = step; y < h; y += step) {
      canvas.drawLine(Offset(0, y), Offset(w, y), grid);
    }
  }

  @override
  bool shouldRepaint(covariant _SplashBackdropPainter oldDelegate) => false;
}
