import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists appearance and in-app notification preferences.
class SettingsService extends ChangeNotifier {
  SettingsService(this._prefs) {
    _load();
  }

  final SharedPreferences _prefs;

  static const String _themeKey = 'wt_settings_theme_v1';
  static const String _notifyQuizKey = 'wt_settings_notify_quiz_v1';
  static const String _notifyTermsKey = 'wt_settings_notify_terms_v1';
  static const String _notifyWeeklyKey = 'wt_settings_notify_weekly_v1';
  static const String _onboardingKey = 'wt_onboarding_completed_v1';

  ThemeMode _themeMode = ThemeMode.light;
  bool _quizReminders = true;
  bool _newTermAlerts = true;
  bool _weeklySummary = false;
  bool _onboardingCompleted = false;

  ThemeMode get themeMode => _themeMode;
  bool get quizReminders => _quizReminders;
  bool get newTermAlerts => _newTermAlerts;
  bool get weeklySummary => _weeklySummary;
  bool get onboardingCompleted => _onboardingCompleted;

  void _load() {
    switch (_prefs.getString(_themeKey)) {
      case 'dark':
        _themeMode = ThemeMode.dark;
        break;
      case 'system':
        _themeMode = ThemeMode.system;
        break;
      default:
        _themeMode = ThemeMode.light;
    }
    _quizReminders = _prefs.getBool(_notifyQuizKey) ?? true;
    _newTermAlerts = _prefs.getBool(_notifyTermsKey) ?? true;
    _weeklySummary = _prefs.getBool(_notifyWeeklyKey) ?? false;
    _onboardingCompleted = _prefs.getBool(_onboardingKey) ?? false;
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    await _prefs.setString(_themeKey, mode.name);
    notifyListeners();
  }

  Future<void> setQuizReminders(bool value) async {
    _quizReminders = value;
    await _prefs.setBool(_notifyQuizKey, value);
    notifyListeners();
  }

  Future<void> setNewTermAlerts(bool value) async {
    _newTermAlerts = value;
    await _prefs.setBool(_notifyTermsKey, value);
    notifyListeners();
  }

  Future<void> setWeeklySummary(bool value) async {
    _weeklySummary = value;
    await _prefs.setBool(_notifyWeeklyKey, value);
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    _onboardingCompleted = true;
    await _prefs.setBool(_onboardingKey, true);
    notifyListeners();
  }

  /// Intended for development / demos.
  Future<void> resetOnboarding() async {
    _onboardingCompleted = false;
    await _prefs.setBool(_onboardingKey, false);
    notifyListeners();
  }
}
