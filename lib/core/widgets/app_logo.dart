import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// WORKTERMS brand mark: a gold scales-of-justice emblem with a verification
/// check, symbolising clear and trustworthy work knowledge.
class WorkTermsLogo extends StatelessWidget {
  const WorkTermsLogo({super.key, this.size = 72, this.showGlow = false});

  final double size;
  final bool showGlow;

  @override
  Widget build(BuildContext context) {
    final double radius = size * 0.28;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: AppColors.goldGradient,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.55),
          width: size * 0.028,
        ),
        boxShadow: <BoxShadow>[
          if (showGlow)
            BoxShadow(
              color: AppColors.gold.withValues(alpha: 0.38),
              blurRadius: size * 0.55,
              spreadRadius: size * 0.02,
            ),
          BoxShadow(
            color: AppColors.navyDeep.withValues(alpha: 0.28),
            blurRadius: size * 0.22,
            offset: Offset(0, size * 0.09),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.fromLTRB(
              size * 0.12,
              size * 0.10,
              size * 0.12,
              size * 0.14,
            ),
            child: CustomPaint(
              painter: _WorkTermsEmblemPainter(
                color: AppColors.navyDeep,
                accent: AppColors.navyMid,
                strokeScale: size,
              ),
              child: const SizedBox.expand(),
            ),
          ),
          Positioned(
            right: size * 0.07,
            bottom: size * 0.07,
            child: Container(
              width: size * 0.31,
              height: size * 0.31,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[AppColors.navy, AppColors.navyDeep],
                ),
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.goldLight,
                  width: size * 0.03,
                ),
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: AppColors.navyDeep.withValues(alpha: 0.30),
                    blurRadius: size * 0.10,
                    offset: Offset(0, size * 0.03),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Icon(
                Icons.check_rounded,
                color: AppColors.goldLight,
                size: size * 0.20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Hand-drawn scales of justice emblem used across the brand.
///
/// The mark is drawn on a 100 × 100 grid so it stays crisp at every size,
/// from the 34 px header lockup to the large animated splash emblem.
class _WorkTermsEmblemPainter extends CustomPainter {
  const _WorkTermsEmblemPainter({
    required this.color,
    required this.accent,
    required this.strokeScale,
  });

  final Color color;
  final Color accent;
  final double strokeScale;

  @override
  void paint(Canvas canvas, Size size) {
    final double unit = strokeScale / 100;
    Offset p(double x, double y) => Offset(x * unit, y * unit);

    final Paint stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5.2 * unit
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final Paint fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final Paint highlight = Paint()
      ..color = accent.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4 * unit
      ..strokeCap = StrokeCap.round;

    // Finial — a small diamond crowning the pillar.
    final Path finial = Path()
      ..moveTo(50 * unit, 10 * unit)
      ..lineTo(56.5 * unit, 19 * unit)
      ..lineTo(50 * unit, 28 * unit)
      ..lineTo(43.5 * unit, 19 * unit)
      ..close();
    final Offset origin = Offset(50 * unit, 19 * unit);
    canvas.save();
    canvas.translate(origin.dx, origin.dy);
    canvas.rotate(0.0);
    canvas.translate(-origin.dx, -origin.dy);
    canvas.drawPath(finial, fill);
    canvas.restore();

    // Balance beam.
    canvas.drawLine(p(19, 33), p(81, 33), stroke);
    canvas.drawCircle(p(19, 33), 3.4 * unit, fill);
    canvas.drawCircle(p(81, 33), 3.4 * unit, fill);

    // Central pillar with a refined highlight.
    canvas.drawLine(p(50, 23), p(50, 78), stroke);
    canvas.drawLine(p(46.4, 34), p(46.4, 75), highlight);

    // Left pan.
    canvas.drawLine(p(19, 33), p(8, 51), stroke);
    canvas.drawLine(p(19, 33), p(30, 51), stroke);
    _drawPan(canvas, unit, 19, 51, fill, stroke);

    // Right pan.
    canvas.drawLine(p(81, 33), p(70, 51), stroke);
    canvas.drawLine(p(81, 33), p(92, 51), stroke);
    _drawPan(canvas, unit, 81, 51, fill, stroke);

    // Stepped base.
    canvas.drawLine(p(31, 81), p(69, 81), stroke);
    canvas.drawLine(p(39, 74), p(61, 74), stroke);
    canvas.drawCircle(p(50, 74), 4.4 * unit, fill);
  }

  void _drawPan(
    Canvas canvas,
    double unit,
    double cx,
    double rimY,
    Paint fill,
    Paint stroke,
  ) {
    // The bowl hangs from the two strings; its rim is a crisp navy stroke
    // and the body a gentle curve that stays readable at 34 px.
    final Path bowl = Path()
      ..moveTo((cx - 12) * unit, rimY * unit)
      ..quadraticBezierTo(
        (cx - 11) * unit,
        (rimY + 16) * unit,
        cx * unit,
        (rimY + 17) * unit,
      )
      ..quadraticBezierTo(
        (cx + 11) * unit,
        (rimY + 16) * unit,
        (cx + 12) * unit,
        rimY * unit,
      )
      ..close();
    canvas.drawPath(bowl, fill);
    canvas.drawLine(
      Offset((cx - 12.5) * unit, rimY * unit),
      Offset((cx + 12.5) * unit, rimY * unit),
      stroke..strokeWidth = 4.4 * unit,
    );
    stroke.strokeWidth = 5.2 * unit;
  }

  @override
  bool shouldRepaint(covariant _WorkTermsEmblemPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.accent != accent ||
        oldDelegate.strokeScale != strokeScale;
  }
}

/// "WORKTERMS" wordmark rendered in brand colours.
class AppWordmark extends StatelessWidget {
  const AppWordmark({
    super.key,
    this.light = false,
    this.fontSize = 24,
    this.letterSpacing = 3.4,
  });

  final bool light;
  final double fontSize;
  final double letterSpacing;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color workColor = light ? Colors.white : palette.navy;
    final Color termsColor = light
        ? AppColors.goldLight
        : (context.isDark ? AppColors.goldLight : AppColors.goldDark);
    return Text.rich(
      TextSpan(
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: fontSize,
          fontWeight: FontWeight.w800,
          letterSpacing: letterSpacing,
          height: 1.1,
        ),
        children: <InlineSpan>[
          TextSpan(
            text: 'WORK',
            style: TextStyle(color: workColor),
          ),
          TextSpan(
            text: 'TERMS',
            style: TextStyle(color: termsColor),
          ),
        ],
      ),
    );
  }
}

/// Logo + wordmark + optional tagline, used on auth and splash headers.
class BrandLockup extends StatelessWidget {
  const BrandLockup({
    super.key,
    this.logoSize = 64,
    this.fontSize = 22,
    this.showTagline = false,
    this.light = false,
    this.axis = Axis.vertical,
  });

  final double logoSize;
  final double fontSize;
  final bool showTagline;
  final bool light;
  final Axis axis;

  @override
  Widget build(BuildContext context) {
    final Widget logo = WorkTermsLogo(size: logoSize, showGlow: true);
    final Widget text = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: axis == Axis.vertical
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: <Widget>[
        AppWordmark(light: light, fontSize: fontSize),
        if (showTagline) ...<Widget>[
          const SizedBox(height: 6),
          Text(
            'Understand Your Work, Know Your Rights',
            textAlign: axis == Axis.vertical
                ? TextAlign.center
                : TextAlign.start,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.2,
              color: light
                  ? Colors.white.withValues(alpha: 0.72)
                  : context.palette.textSecondary,
            ),
          ),
        ],
      ],
    );

    if (axis == Axis.horizontal) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          logo,
          const SizedBox(width: 14),
          Flexible(child: text),
        ],
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[logo, const SizedBox(height: 18), text],
    );
  }
}
