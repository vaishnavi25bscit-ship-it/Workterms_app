import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../services/bookmark_service.dart';
import '../theme/app_colors.dart';
import 'common_widgets.dart';

/// Animated bookmark toggle used on term, rights and clause pages.
class BookmarkButton extends StatelessWidget {
  const BookmarkButton({
    super.key,
    required this.type,
    required this.id,
    this.onDark = false,
    this.foregroundColor,
    this.backgroundColor,
    this.size = 42,
    this.showFeedback = true,
  });

  final BookmarkType type;
  final String id;
  final bool onDark;
  final Color? foregroundColor;
  final Color? backgroundColor;
  final double size;
  final bool showFeedback;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final BookmarkService service = context.watch<BookmarkService>();
    final bool saved = service.isSaved(type, id);

    final Color bg = backgroundColor ??
        (onDark
            ? Colors.white.withValues(alpha: 0.14)
            : palette.surfaceAlt.withValues(alpha: 0.9));
    final Color iconColor = saved
        ? AppColors.gold
        : (foregroundColor ?? (onDark ? Colors.white : palette.textSecondary));

    return Tooltip(
      message:
          saved ? 'Remove from bookmarks' : 'Save to bookmarks',
      child: PressScale(
        onTap: () async {
          final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
          final bool nowSaved = await service.toggle(type, id);
          if (!showFeedback) return;
          messenger
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                duration: const Duration(milliseconds: 1400),
                content: Text(
                  nowSaved
                      ? 'Saved to bookmarks'
                      : 'Removed from bookmarks',
                ),
              ),
            );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: saved
                ? AppColors.gold.withValues(alpha: onDark ? 0.22 : 0.16)
                : bg,
            shape: BoxShape.circle,
            border: Border.all(
              color: saved
                  ? AppColors.gold.withValues(alpha: 0.7)
                  : (onDark
                      ? Colors.white.withValues(alpha: 0.28)
                      : palette.border),
              width: 1.1,
            ),
          ),
          alignment: Alignment.center,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 240),
            transitionBuilder: (Widget child, Animation<double> animation) {
              return ScaleTransition(
                scale: CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOutBack,
                ),
                child: FadeTransition(opacity: animation, child: child),
              );
            },
            child: Icon(
              saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
              key: ValueKey<bool>(saved),
              size: size * 0.5,
              color: iconColor,
            ),
          ),
        ),
      ),
    );
  }
}
