import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProgressService extends ChangeNotifier {
  ProgressService._();

  static final ProgressService instance = ProgressService._();

  static const _completedTopicsKey = 'responda_completed_topics';
  static const _lastQuizScoreKey = 'responda_last_quiz_score';
  static const _lastQuizTotalKey = 'responda_last_quiz_total';

  final Set<String> _completedTopics = {};
  int? _lastQuizScore;
  int? _lastQuizTotal;

  Set<String> get completedTopics => Set.unmodifiable(_completedTopics);
  int? get lastQuizScore => _lastQuizScore;
  int? get lastQuizTotal => _lastQuizTotal;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_completedTopicsKey) ?? [];
    _completedTopics
      ..clear()
      ..addAll(saved);
    _lastQuizScore = prefs.getInt(_lastQuizScoreKey);
    _lastQuizTotal = prefs.getInt(_lastQuizTotalKey);
    notifyListeners();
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
