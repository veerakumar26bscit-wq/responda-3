import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProgressService extends ChangeNotifier {
  ProgressService._();

  static final ProgressService instance = ProgressService._();

  static const _completedTopicsKey = 'responda_completed_topics';
  static const _bookmarkedTopicsKey = 'responda_bookmarked_topics';
  static const _languageKey = 'responda_language';
  static const _userNameKey = 'responda_user_name';
  static const _lastQuizScoreKey = 'responda_last_quiz_score';
  static const _lastQuizTotalKey = 'responda_last_quiz_total';

  final Set<String> _completedTopics = {};
  final Set<String> _bookmarkedTopics = {};
  String _language = 'en';
  String _userName = 'Responda Learner';
  int? _lastQuizScore;
  int? _lastQuizTotal;

  Set<String> get completedTopics => Set.unmodifiable(_completedTopics);
  Set<String> get bookmarkedTopics => Set.unmodifiable(_bookmarkedTopics);
  String get language => _language;
  bool get isTamil => _language == 'ta';
  String get userName => _userName;
  int? get lastQuizScore => _lastQuizScore;
  int? get lastQuizTotal => _lastQuizTotal;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_completedTopicsKey) ?? [];
    final savedBookmarks = prefs.getStringList(_bookmarkedTopicsKey) ?? [];
    _completedTopics
      ..clear()
      ..addAll(saved);
    _bookmarkedTopics
      ..clear()
      ..addAll(savedBookmarks);
    _language = prefs.getString(_languageKey) ?? 'en';
    _userName = prefs.getString(_userNameKey) ?? 'Responda Learner';
    _lastQuizScore = prefs.getInt(_lastQuizScoreKey);
    _lastQuizTotal = prefs.getInt(_lastQuizTotalKey);
    notifyListeners();
  }

  Future<void> toggleBookmark(String title) async {
    if (_bookmarkedTopics.contains(title)) {
      _bookmarkedTopics.remove(title);
    } else {
      _bookmarkedTopics.add(title);
    }
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_bookmarkedTopicsKey, _bookmarkedTopics.toList());
  }

  Future<void> setLanguage(String code) async {
    if (_language == code) return;
    _language = code;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, code);
  }

  Future<void> setUserName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty || trimmed == _userName) return;
    _userName = trimmed;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userNameKey, trimmed);
  }

  Future<void> toggleTopic(String title) async {
    if (_completedTopics.contains(title)) {
      _completedTopics.remove(title);
    } else {
      _completedTopics.add(title);
    }
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_completedTopicsKey, _completedTopics.toList());
  }

  Future<void> recordQuizResult(int score, int total) async {
    _lastQuizScore = score;
    _lastQuizTotal = total;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_lastQuizScoreKey, score);
    await prefs.setInt(_lastQuizTotalKey, total);
  }
}
