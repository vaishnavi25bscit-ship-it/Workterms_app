import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Stores recent glossary search queries (newest first, capped at 8).
class SearchHistoryService extends ChangeNotifier {
  SearchHistoryService(this._prefs) {
    _history.addAll(_prefs.getStringList(_storageKey) ?? const <String>[]);
  }

  final SharedPreferences _prefs;

  static const String _storageKey = 'wt_search_history_v1';
  static const int _maxEntries = 8;

  final List<String> _history = <String>[];

  List<String> get history => List<String>.unmodifiable(_history);

  bool get isEmpty => _history.isEmpty;

  Future<void> add(String query) async {
    final String cleaned = query.trim();
    if (cleaned.isEmpty) return;
    _history.removeWhere(
      (String item) => item.toLowerCase() == cleaned.toLowerCase(),
    );
    _history.insert(0, cleaned);
    if (_history.length > _maxEntries) {
      _history.removeRange(_maxEntries, _history.length);
    }
    await _persist();
    notifyListeners();
  }

  Future<void> remove(String query) async {
    _history.remove(query);
    await _persist();
    notifyListeners();
  }

  Future<void> clear() async {
    if (_history.isEmpty) return;
    _history.clear();
    await _persist();
    notifyListeners();
  }

  Future<void> _persist() =>
      _prefs.setStringList(_storageKey, List<String>.from(_history));
}
