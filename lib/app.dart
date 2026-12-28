import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'screens/splash/splash_screen.dart';
import 'services/auth_service.dart';
import 'services/bookmark_service.dart';
import 'services/progress_service.dart';
import 'services/search_history_service.dart';
import 'services/settings_service.dart';

/// Root widget. Owns every persistent service and wires them through
/// [Provider] so all screens share the same live state.
class WorkTermsApp extends StatefulWidget {
  const WorkTermsApp({super.key, required this.prefs});

  final SharedPreferences prefs;

  @override
  State<WorkTermsApp> createState() => _WorkTermsAppState();
}

class _WorkTermsAppState extends State<WorkTermsApp> {
  late final AuthService _authService;
  late final BookmarkService _bookmarkService;
  late final ProgressService _progressService;
  late final SearchHistoryService _searchHistoryService;
  late final SettingsService _settingsService;

  @override
  void initState() {
    super.initState();
    _authService = AuthService(widget.prefs);
    _bookmarkService = BookmarkService(widget.prefs);
    _progressService = ProgressService(widget.prefs, _bookmarkService);
    _searchHistoryService = SearchHistoryService(widget.prefs);
    _settingsService = SettingsService(widget.prefs);
  }

  @override
  void dispose() {
    _authService.dispose();
    _bookmarkService.dispose();
    _progressService.dispose();
    _searchHistoryService.dispose();
    _settingsService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthService>.value(value: _authService),
        ChangeNotifierProvider<BookmarkService>.value(value: _bookmarkService),
        ChangeNotifierProvider<ProgressService>.value(value: _progressService),
        ChangeNotifierProvider<SearchHistoryService>.value(
          value: _searchHistoryService,
        ),
        ChangeNotifierProvider<SettingsService>.value(value: _settingsService),
      ],
      child: Consumer<SettingsService>(
        builder: (BuildContext context, SettingsService settings, Widget? _) {
          return MaterialApp(
            title: 'WORKTERMS',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: settings.themeMode,
            home: const SplashScreen(),
            onGenerateRoute: AppRouter.onGenerateRoute,
          );
        },
      ),
    );
  }
}
