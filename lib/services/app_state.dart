import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';

class AppState extends ChangeNotifier {
  // User progress
  int streak = 6;
  int points = 350;
  List<int> completed = [];
  List<int> saved = [];
  int totalAnswered = 0;
  int totalCorrect = 0;
  int fcIndex = 0;
  int fcRight = 0;
  int fcWrong = 0;
  int quizScore = 0;

  // Papers
  bool etAdded = false;
  bool toiAdded = false;

  // Content
  List<GlossaryWord> glossary = [];
  List<SavedInsight> insights = [];

  // UI state
  String currentFilter = 'all';
  double ttsSpeed = 1.0;

  String get level {
    if (points < 100) return '📖 Beginner';
    if (points < 500) return '📰 Reader';
    if (points < 1000) return '📊 Analyst';
    return '🧠 Mastermind';
  }

  double get progressPct => completed.length / 7.0;

  bool isCompleted(int id) => completed.contains(id);
  bool isSaved(int id) => saved.contains(id);

  void markComplete(int id) {
    if (!completed.contains(id)) {
      completed.add(id);
      streak++;
      points += quizScore * 10;
      notifyListeners();
      saveState();
    }
  }

  void toggleSave(int id) {
    if (saved.contains(id)) {
      saved.remove(id);
    } else {
      saved.add(id);
    }
    notifyListeners();
    saveState();
  }

  void addToGlossary(GlossaryWord word) {
    glossary.insert(0, word);
    notifyListeners();
    saveState();
  }

  void addInsight(SavedInsight insight) {
    insights.insert(0, insight);
    notifyListeners();
    saveState();
  }

  void addPaper(String type) {
    if (type == 'ET') etAdded = true;
    if (type == 'TOI') toiAdded = true;
    notifyListeners();
    saveState();
  }

  void recordQuizAnswer(bool correct) {
    totalAnswered++;
    if (correct) totalCorrect++;
    notifyListeners();
  }

  int get accuracy => totalAnswered > 0
      ? ((totalCorrect / totalAnswered) * 100).round()
      : 0;

  // ── PERSISTENCE ──
  Future<void> loadState() async {
    final prefs = await SharedPreferences.getInstance();
    streak = prefs.getInt('streak') ?? 6;
    points = prefs.getInt('points') ?? 350;
    completed = prefs.getStringList('completed')?.map(int.parse).toList() ?? [];
    saved = prefs.getStringList('saved')?.map(int.parse).toList() ?? [];
    totalAnswered = prefs.getInt('totalAnswered') ?? 0;
    totalCorrect = prefs.getInt('totalCorrect') ?? 0;
    etAdded = prefs.getBool('etAdded') ?? false;
    toiAdded = prefs.getBool('toiAdded') ?? false;
    ttsSpeed = prefs.getDouble('ttsSpeed') ?? 1.0;

    final glossaryJson = prefs.getString('glossary');
    if (glossaryJson != null) {
      final list = jsonDecode(glossaryJson) as List;
      glossary = list.map((e) => GlossaryWord(
        term: e['term'],
        definition: e['def'],
        color: e['color'] ?? '#7C6EF5',
      )).toList();
    }

    notifyListeners();
  }

  Future<void> saveState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('streak', streak);
    await prefs.setInt('points', points);
    await prefs.setStringList('completed', completed.map((e) => e.toString()).toList());
    await prefs.setStringList('saved', saved.map((e) => e.toString()).toList());
    await prefs.setInt('totalAnswered', totalAnswered);
    await prefs.setInt('totalCorrect', totalCorrect);
    await prefs.setBool('etAdded', etAdded);
    await prefs.setBool('toiAdded', toiAdded);
    await prefs.setDouble('ttsSpeed', ttsSpeed);

    final glossaryJson = jsonEncode(glossary.map((g) => {
      'term': g.term,
      'def': g.definition,
      'color': g.color,
    }).toList());
    await prefs.setString('glossary', glossaryJson);
  }
}
