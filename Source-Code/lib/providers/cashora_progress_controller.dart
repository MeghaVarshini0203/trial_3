import 'package:material_ui/material_ui.dart';

import '../models/quiz_question.dart';
import '../models/safety_module.dart';

/// Shared state controller for Cashora learning progress, checklist, quiz,
/// and module category filtering.
class CashoraProgressController extends ChangeNotifier {
  static int get totalModules => SafetyModule.catalog.length;
  static const int totalChecklistItems = 6;
  static int get totalQuizQuestions => QuizQuestion.catalog.length;

  final Set<String> _exploredModuleIds = <String>{};
  final Set<int> _checkedChecklistItems = <int>{};
  final Map<int, int> _quizAnswers = <int, int>{};
  int _quizScore = 0;
  String _selectedCategory = 'All';

  Set<String> get exploredModuleIds => Set.unmodifiable(_exploredModuleIds);
  Set<int> get checkedChecklistItems =>
      Set.unmodifiable(_checkedChecklistItems);
  Map<int, int> get quizAnswers => Map.unmodifiable(_quizAnswers);
  int get quizScore => _quizScore;
  String get selectedCategory => _selectedCategory;

  int get exploredModulesCount => _exploredModuleIds.length;
  int get checklistCompletedCount => _checkedChecklistItems.length;
  int get quizAnsweredCount => _quizAnswers.length;

  double get overallProgress {
    final completed = exploredModulesCount +
        checklistCompletedCount +
        quizAnsweredCount;
    final total = totalModules + totalChecklistItems + totalQuizQuestions;
    return completed / total;
  }

  void markModuleExplored(String moduleId) {
    if (_exploredModuleIds.add(moduleId)) {
      notifyListeners();
    }
  }

  void toggleChecklistItem(int index, bool checked) {
    final changed = checked
        ? _checkedChecklistItems.add(index)
        : _checkedChecklistItems.remove(index);
    if (changed) {
      notifyListeners();
    }
  }

  void resetChecklist() {
    if (_checkedChecklistItems.isNotEmpty) {
      _checkedChecklistItems.clear();
      notifyListeners();
    }
  }

  void updateQuizState(Map<int, int> answers, int score) {
    _quizAnswers
      ..clear()
      ..addAll(answers);
    _quizScore = score;
    notifyListeners();
  }

  void resetQuiz() {
    if (_quizAnswers.isNotEmpty || _quizScore != 0) {
      _quizAnswers.clear();
      _quizScore = 0;
      notifyListeners();
    }
  }

  void selectCategory(String category) {
    if (SafetyModule.categories.contains(category) &&
        _selectedCategory != category) {
      _selectedCategory = category;
      notifyListeners();
    }
  }
}
