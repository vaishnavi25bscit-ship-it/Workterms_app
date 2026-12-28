import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'common_widgets.dart';

/// Signature gold primary action button.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.expand = true,
    this.height = 54,
    this.gradient,
    this.foregroundColor,
    this.trailingIcon,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final bool expand;
  final double height;
  final Gradient? gradient;
  final Color? foregroundColor;
  final IconData? trailingIcon;

  @override
  Widget build(BuildContext context) {
    final bool enabled = onPressed != null && !isLoading;
    final Color fg = foregroundColor ?? AppColors.navyDeep;

    final Widget content = Container(
      height: height,
      width: expand ? double.infinity : null,
      padding: EdgeInsets.symmetric(horizontal: expand ? 20 : 24),
      decoration: BoxDecoration(
        gradient: gradient ?? AppColors.goldGradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: enabled
            ? <BoxShadow>[
                BoxShadow(
                  color: AppColors.gold.withValues(alpha: context.isDark ? 0.22 : 0.34),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                  spreadRadius: -4,
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          if (isLoading)
            const SizedBox(
              width: 19,
              height: 19,
              child: CircularProgressIndicator(
                strokeWidth: 2.4,
                color: AppColors.navyDeep,
              ),
            )
          else if (icon != null)
            Icon(icon, size: 19, color: fg),
          if (isLoading || icon != null) const SizedBox(width: 9),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 15,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.1,
                color: fg,
              ),
            ),
          ),
          if (trailingIcon != null) ...<Widget>[
            const SizedBox(width: 8),
            Icon(trailingIcon, size: 19, color: fg),
          ],
        ],
      ),
    );

    return PressScale(
      onTap: enabled ? onPressed : null,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 180),
        opacity: enabled ? 1 : 0.55,
        child: content,
      ),
    );
  }
}

/// Outlined secondary action button that adapts to light and dark themes.
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.expand = true,
    this.height = 52,
    this.foregroundColor,
    this.borderColor,
    this.backgroundColor,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool expand;
  final double height;
  final Color? foregroundColor;
  final Color? borderColor;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color fg = foregroundColor ?? palette.textPrimary;
    final bool enabled = onPressed != null;
    return PressScale(
      onTap: enabled ? onPressed : null,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 180),
        opacity: enabled ? 1 : 0.5,
        child: Container(
          height: height,
          width: expand ? double.infinity : null,
          padding: EdgeInsets.symmetric(horizontal: expand ? 20 : 22),
          decoration: BoxDecoration(
            color: backgroundColor ?? palette.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor ?? palette.border, width: 1.2),
          ),
          child: Row(
            mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (icon != null) ...<Widget>[
                Icon(icon, size: 19, color: fg),
                const SizedBox(width: 9),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: fg,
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

/// Small circular icon button with optional background and border.
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 42,
    this.iconSize = 20,
    this.color,
    this.backgroundColor,
    this.borderColor,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final double iconSize;
  final Color? color;
  final Color? backgroundColor;
  final Color? borderColor;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Widget button = PressScale(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: backgroundColor ?? palette.surface,
          shape: BoxShape.circle,
          border: Border.all(
            color: borderColor ?? palette.border,
            width: 1.1,
          ),
        ),
        alignment: Alignment.center,
        child: Icon(icon, size: iconSize, color: color ?? palette.textPrimary),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip!, child: button);
  }
}
