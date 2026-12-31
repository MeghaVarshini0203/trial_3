import 'package:material_ui/material_ui.dart';

import '../models/bookmark_item.dart';
import '../models/quiz_question.dart';
import '../models/safety_module.dart';
import '../services/bookmark_service.dart';
import '../services/local_storage_service.dart';

/// Shared state controller for Cashora learning progress, checklist, quiz,
/// module category filtering, and locally persisted bookmarks/progress.
class CashoraProgressController extends ChangeNotifier {
  CashoraProgressController({
    this.bookmarkService = const BookmarkService(),
    this.storageService = const LocalStorageService(),
  });

  final BookmarkService bookmarkService;
  final LocalStorageService storageService;

  static int get totalModules => SafetyModule.catalog.length;
  static const int totalChecklistItems = 6;
  static int get totalQuizQuestions => QuizQuestion.catalog.length;

  final Set<String> _exploredModuleIds = <String>{};
  final Set<int> _checkedChecklistItems = <int>{};
  final Map<int, int> _quizAnswers = <int, int>{};
  final List<BookmarkItem> _bookmarks = <BookmarkItem>[];
  int _quizScore = 0;
  String _selectedCategory = 'All';

  Set<String> get exploredModuleIds => Set.unmodifiable(_exploredModuleIds);
  Set<int> get checkedChecklistItems =>
      Set.unmodifiable(_checkedChecklistItems);
  Map<int, int> get quizAnswers => Map.unmodifiable(_quizAnswers);
  List<BookmarkItem> get bookmarks => List.unmodifiable(_bookmarks);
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

  Future<void> loadAll() async {
    await Future.wait([loadBookmarks(), loadProgress()]);
  }

  Future<void> loadProgress() async {
    final stored = await storageService.loadProgress();
    _exploredModuleIds
      ..clear()
      ..addAll(stored.completedLessons);
    _checkedChecklistItems
      ..clear()
      ..addAll(stored.checklistItems);
    _quizAnswers
      ..clear()
      ..addAll(stored.quizAnswers);
    _quizScore = stored.quizScore;
    notifyListeners();
  }

  Future<void> loadBookmarks() async {
    final saved = await bookmarkService.loadBookmarks();
    _bookmarks
      ..clear()
      ..addAll(saved);
    notifyListeners();
  }

  bool isBookmarked(String id) => _bookmarks.any((item) => item.id == id);

  Future<void> toggleBookmark(BookmarkItem item) async {
    final existingIndex = _bookmarks.indexWhere((b) => b.id == item.id);
    if (existingIndex >= 0) {
      _bookmarks.removeAt(existingIndex);
    } else {
      _bookmarks.insert(0, item);
    }
    notifyListeners();
    await bookmarkService.saveBookmarks(_bookmarks);
  }

  Future<void> removeBookmark(String id) async {
    final before = _bookmarks.length;
    _bookmarks.removeWhere((b) => b.id == id);
    if (_bookmarks.length != before) {
      notifyListeners();
      await bookmarkService.saveBookmarks(_bookmarks);
    }
  }

  void markModuleExplored(String moduleId) {
    if (_exploredModuleIds.add(moduleId)) {
      notifyListeners();
      storageService.saveCompletedLessons(_exploredModuleIds);
    }
  }

  void toggleChecklistItem(int index, bool checked) {
    final changed = checked
        ? _checkedChecklistItems.add(index)
        : _checkedChecklistItems.remove(index);
    if (changed) {
      notifyListeners();
      storageService.saveChecklistItems(_checkedChecklistItems);
    }
  }

  void resetChecklist() {
    if (_checkedChecklistItems.isNotEmpty) {
      _checkedChecklistItems.clear();
      notifyListeners();
      storageService.saveChecklistItems(_checkedChecklistItems);
    }
  }

  void updateQuizState(Map<int, int> answers, int score) {
    _quizAnswers
      ..clear()
      ..addAll(answers);
    _quizScore = score;
    notifyListeners();
    storageService.saveQuizResults(_quizAnswers, _quizScore);
  }

  void resetQuiz() {
    if (_quizAnswers.isNotEmpty || _quizScore != 0) {
      _quizAnswers.clear();
      _quizScore = 0;
      notifyListeners();
      storageService.saveQuizResults(_quizAnswers, _quizScore);
    }
  }

  void selectCategory(String category) {
    if (SafetyModule.categories.contains(category) &&
        _selectedCategory != category) {
      _selectedCategory = category;
      notifyListeners();
    }
  }

  Future<void> resetAllProgress() async {
    _exploredModuleIds.clear();
    _checkedChecklistItems.clear();
    _quizAnswers.clear();
    _quizScore = 0;
    notifyListeners();
    await storageService.clearLearningProgress();
  }
}
