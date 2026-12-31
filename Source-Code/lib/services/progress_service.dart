import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:flutter/foundation.dart';

import 'local_db.dart';

class ProgressService extends ChangeNotifier {
  ProgressService._();

  static final ProgressService instance = ProgressService._();

  final Set<String> _completedTopics = {};
  final Set<String> _bookmarkedTopics = {};
  String _language = 'en';
  String _userName = 'Responda Learner';
  ThemeMode _themeMode = ThemeMode.system;
  int? _lastQuizScore;
  int? _lastQuizTotal;

  Set<String> get completedTopics => Set.unmodifiable(_completedTopics);
  Set<String> get bookmarkedTopics => Set.unmodifiable(_bookmarkedTopics);
  String get language => _language;
  bool get isTamil => _language == 'ta';
  String get userName => _userName;
  ThemeMode get themeMode => _themeMode;
  int? get lastQuizScore => _lastQuizScore;
  int? get lastQuizTotal => _lastQuizTotal;

  Future<void> load() async {
    try {
      final profile = await LocalDb.instance.loadProfile();
      _language = profile['language'] ?? 'en';
      _userName = profile['user_name'] ?? 'Responda Learner';
      final savedTheme = profile['theme_mode'] ?? 'system';
      _themeMode = switch (savedTheme) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };

      final bookmarks = await LocalDb.instance.loadBookmarks();
      _bookmarkedTopics
        ..clear()
        ..addAll(bookmarks);

      final completed = await LocalDb.instance.loadCompletedTopics();
      _completedTopics
        ..clear()
        ..addAll(completed);

      final latestQuiz = await LocalDb.instance.loadLatestQuizResult();
      if (latestQuiz != null) {
        _lastQuizScore = latestQuiz['score'];
        _lastQuizTotal = latestQuiz['total'];
      }
      notifyListeners();
    } catch (_) {
      // Gracefully fall back to in-memory state when SQLite is unavailable
      // (e.g. headless widget test environment).
    }
  }

  Future<void> toggleBookmark(String title) async {
    final added = !_bookmarkedTopics.contains(title);
    if (added) {
      _bookmarkedTopics.add(title);
    } else {
      _bookmarkedTopics.remove(title);
    }
    notifyListeners();
    try {
      if (added) {
        await LocalDb.instance.addBookmark(title);
      } else {
        await LocalDb.instance.removeBookmark(title);
      }
    } catch (_) {}
  }

  Future<void> setLanguage(String code) async {
    if (_language == code) return;
    _language = code;
    notifyListeners();
    try {
      await LocalDb.instance.setProfileValue('language', code);
    } catch (_) {}
  }

  Future<void> setUserName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty || trimmed == _userName) return;
    _userName = trimmed;
    notifyListeners();
    try {
      await LocalDb.instance.setProfileValue('user_name', trimmed);
    } catch (_) {}
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    try {
      await LocalDb.instance.setProfileValue('theme_mode', mode.name);
    } catch (_) {}
  }

  Future<void> toggleTopic(String title) async {
    final added = !_completedTopics.contains(title);
    if (added) {
      _completedTopics.add(title);
    } else {
      _completedTopics.remove(title);
    }
    notifyListeners();
    try {
      if (added) {
        await LocalDb.instance.addCompletedTopic(title);
      } else {
        await LocalDb.instance.removeCompletedTopic(title);
      }
    } catch (_) {}
  }

  Future<void> recordQuizResult(int score, int total) async {
    _lastQuizScore = score;
    _lastQuizTotal = total;
    notifyListeners();
    try {
      await LocalDb.instance.insertQuizResult(score, total);
    } catch (_) {}
  }
}
