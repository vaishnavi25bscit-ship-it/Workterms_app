import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Wraps a child with a subtle shrink animation while it is pressed.
class PressScale extends StatefulWidget {
  const PressScale({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.pressedScale = 0.97,
    this.behavior = HitTestBehavior.opaque,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double pressedScale;
  final HitTestBehavior behavior;

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value || !mounted) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final bool enabled = widget.onTap != null || widget.onLongPress != null;
    return GestureDetector(
      behavior: widget.behavior,
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      onTapDown: enabled ? (_) => _setPressed(true) : null,
      onTapUp: enabled ? (_) => _setPressed(false) : null,
      onTapCancel: enabled ? () => _setPressed(false) : null,
      child: AnimatedScale(
        scale: _pressed ? widget.pressedScale : 1.0,
        duration: const Duration(milliseconds: 130),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}

/// A one-shot fade + slide entrance animation, with an optional delay so lists
/// can stagger their items smoothly.
class FadeSlideIn extends StatelessWidget {
  const FadeSlideIn({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 520),
    this.offsetY = 22,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final double offsetY;

  @override
  Widget build(BuildContext context) {
    final int totalMs = delay.inMilliseconds + duration.inMilliseconds;
    final double startFraction =
        totalMs == 0 ? 0 : delay.inMilliseconds / totalMs;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: totalMs),
      curve: Curves.linear,
      child: child,
      builder: (BuildContext context, double value, Widget? animatedChild) {
        final double raw = totalMs == 0
            ? 1
            : ((value - startFraction) / (1 - startFraction)).clamp(0.0, 1.0);
        final double curved = Curves.easeOutCubic.transform(raw);
        return Opacity(
          opacity: curved,
          child: Transform.translate(
            offset: Offset(0, offsetY * (1 - curved)),
            child: animatedChild,
          ),
        );
      },
    );
  }
}

/// Constrains content to a comfortable reading width on tablets and desktops.
class ResponsiveCenter extends StatelessWidget {
  const ResponsiveCenter({
    super.key,
    required this.child,
    this.maxWidth = 1120,
    this.padding = const EdgeInsets.symmetric(horizontal: 20),
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// Soft tinted square that holds an icon. Used on cards and detail headers.
class IconTile extends StatelessWidget {
  const IconTile({
    super.key,
    required this.icon,
    required this.color,
    this.size = 46,
    this.iconSize = 23,
    this.radius = 15,
    this.background,
  });

  final IconData icon;
  final Color color;
  final double size;
  final double iconSize;
  final double radius;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background ?? color.withValues(alpha: context.isDark ? 0.22 : 0.12),
        borderRadius: BorderRadius.circular(radius),
      ),
      alignment: Alignment.center,
      child: Icon(icon, color: color, size: iconSize),
    );
  }
}

/// Rounded card with the signature WORKTERMS border and soft shadow.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.margin,
    this.onTap,
    this.onLongPress,
    this.gradient,
    this.color,
    this.borderColor,
    this.showBorder = true,
    this.radius = 22,
    this.shadow = true,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Gradient? gradient;
  final Color? color;
  final Color? borderColor;
  final bool showBorder;
  final double radius;
  final bool shadow;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Widget card = Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: gradient == null ? (color ?? palette.surface) : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(radius),
        border: showBorder
            ? Border.all(
                color: borderColor ??
                    (gradient != null
                        ? Colors.white.withValues(alpha: 0.10)
                        : palette.border),
              )
            : null,
        boxShadow: shadow
            ? <BoxShadow>[
                BoxShadow(
                  color: palette.shadow,
                  blurRadius: 26,
                  offset: const Offset(0, 12),
                  spreadRadius: -8,
                ),
              ]
            : null,
      ),
      child: child,
    );

    if (onTap == null && onLongPress == null) return card;
    return PressScale(onTap: onTap, onLongPress: onLongPress, child: card);
  }
}

/// Card with an icon header and rich text body, used on detail pages.
class DetailSectionCard extends StatelessWidget {
  const DetailSectionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.child,
    this.accent,
    this.tintedBackground,
    this.padding = const EdgeInsets.all(18),
  });

  final IconData icon;
  final String title;
  final Widget child;
  final Color? accent;
  final Color? tintedBackground;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color color = accent ?? palette.gold;
    return AppCard(
      padding: padding,
      color: tintedBackground,
      showBorder: tintedBackground == null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              IconTile(icon: icon, color: color, size: 38, iconSize: 20, radius: 12),
              const SizedBox(width: 12),
              Expanded(
                child: Text(title, style: context.textTheme.titleMedium),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

/// Simple coloured pill label.
class TagPill extends StatelessWidget {
  const TagPill({
    super.key,
    required this.label,
    this.color,
    this.background,
    this.icon,
    this.dense = false,
  });

  final String label;
  final Color? color;
  final Color? background;
  final IconData? icon;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color fg = color ?? palette.textSecondary;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dense ? 9 : 12,
        vertical: dense ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: background ?? fg.withValues(alpha: context.isDark ? 0.2 : 0.1),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            Icon(icon, size: dense ? 12 : 14, color: fg),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: dense ? 10.5 : 11.5,
              fontWeight: FontWeight.w600,
              color: fg,
              height: 1.25,
            ),
          ),
        ],
      ),
    );
  }
}

/// Bullet list row with a gold check or custom icon.
class BulletItem extends StatelessWidget {
  const BulletItem({
    super.key,
    required this.text,
    this.icon = Icons.check_circle_rounded,
    this.color,
    this.iconSize = 19,
    this.spacing = 12,
    this.textStyle,
  });

  final String text;
  final IconData icon;
  final Color? color;
  final double iconSize;
  final double spacing;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return Padding(
      padding: EdgeInsets.only(bottom: spacing),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(icon, size: iconSize, color: color ?? palette.gold),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: textStyle ??
                  context.textTheme.bodyMedium?.copyWith(
                    color: palette.textPrimary,
                    height: 1.6,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
