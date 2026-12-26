import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../utils/apk_download.dart';
import '../utils/apk_info.dart';
import 'common_widgets.dart';

/// Web-only call-to-action that downloads the signed Android APK hosted with
/// the web build (`web/downloads/WORKTERMS-v1.0.0-release.apk`).
///
/// Renders nothing on Android/iOS/desktop or in VM widget tests, so the
/// native app experience and test suite are unchanged.
class ApkDownloadButton extends StatelessWidget {
  const ApkDownloadButton({super.key, this.topSpacing = 0});

  /// Space above the button; ignored when the button is not shown.
  final double topSpacing;

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb || !canDownloadApk) return const SizedBox.shrink();

    final AppPalette palette = context.palette;
    final Color accent = readableAccent(context, AppColors.goldDark);

    return Padding(
      padding: EdgeInsets.only(top: topSpacing),
      child: PressScale(
        key: const Key('apk_download_button'),
        onTap: () {
          downloadApk();
          ScaffoldMessenger.maybeOf(context)?.showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              content: Text(
                'Downloading $kApkFileName — check your browser downloads.',
              ),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
          decoration: BoxDecoration(
            color: context.isDark
                ? AppColors.gold.withValues(alpha: 0.10)
                : AppColors.navy.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.gold.withValues(alpha: 0.55)),
          ),
          child: Row(
            children: <Widget>[
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.gold.withValues(
                    alpha: context.isDark ? 0.20 : 0.18,
                  ),
                  borderRadius: BorderRadius.circular(13),
                ),
                alignment: Alignment.center,
                child: Icon(Icons.android_rounded, size: 22, color: accent),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      'Download Android APK',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13.2,
                        fontWeight: FontWeight.w700,
                        color: palette.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      '$kApkVersionLabel  •  $kApkSizeLabel  •  Signed release',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 10.6,
                        fontWeight: FontWeight.w500,
                        color: palette.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.download_rounded, size: 21, color: accent),
            ],
          ),
        ),
      ),
    );
  }
}
