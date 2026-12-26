import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Types of content that can be bookmarked by the user.
enum BookmarkType {
  term('term'),
  right('right'),
  clause('clause');

  const BookmarkType(this.key);

  final String key;

  static BookmarkType? fromKey(String key) {
    for (final BookmarkType type in BookmarkType.values) {
      if (type.key == key) return type;
    }
    return null;
  }
}

/// Persists bookmarked glossary terms, employee rights and agreement clauses.
class BookmarkService extends ChangeNotifier {
  BookmarkService(this._prefs) {
    _load();
  }

  final SharedPreferences _prefs;

  static const String _storageKey = 'wt_bookmarks_v1';

  /// Stored as insertion-ordered `"type:id"` keys.
  final List<String> _entries = <String>[];

  void _load() {
    _entries
      ..clear()
      ..addAll(_prefs.getStringList(_storageKey) ?? const <String>[]);
  }

  Future<void> _persist() => _prefs.setStringList(_storageKey, List<String>.from(_entries));

  static String _compose(BookmarkType type, String id) => '${type.key}:$id';

  bool isSaved(BookmarkType type, String id) =>
      _entries.contains(_compose(type, id));

  int countOf(BookmarkType type) =>
      _entries.where((String e) => e.startsWith('${type.key}:')).length;

  int get total => _entries.length;

  List<String> idsOf(BookmarkType type) {
    final String prefix = '${type.key}:';
    return _entries
        .where((String e) => e.startsWith(prefix))
        .map((String e) => e.substring(prefix.length))
        .toList(growable: false);
  }

  /// Toggles a bookmark and returns `true` when it is now saved.
  Future<bool> toggle(BookmarkType type, String id) async {
    final String entry = _compose(type, id);
    final bool nowSaved;
    if (_entries.contains(entry)) {
      _entries.remove(entry);
      nowSaved = false;
    } else {
      _entries.add(entry);
      nowSaved = true;
    }
    await _persist();
    notifyListeners();
    return nowSaved;
  }

  Future<void> clearAll() async {
    _entries.clear();
    await _persist();
    notifyListeners();
  }
}
