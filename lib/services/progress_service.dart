import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/agreement_data.dart';
import '../data/employer_data.dart';
import '../data/glossary_data.dart';
import '../data/rights_data.dart';
import '../data/scenario_data.dart';
import '../models/glossary_term.dart';
import '../models/learning_models.dart';
import 'bookmark_service.dart';

/// Tracks everything the learner has explored: viewed terms, completed
/// topics, solved scenarios and quiz attempts. All data is stored locally.
class ProgressService extends ChangeNotifier {
  ProgressService(this._prefs, this._bookmarks) {
    _load();
    // Saved items power the bookmark achievements, so refresh listeners
    // whenever the bookmark shelf changes.
    _bookmarks.addListener(notifyListeners);
  }

  @override
  void dispose() {
    _bookmarks.removeListener(notifyListeners);
    super.dispose();
  }

  final SharedPreferences _prefs;
  final BookmarkService _bookmarks;

  static const String _viewedTermsKey = 'wt_viewed_terms_v1';
  static const String _rightsKey = 'wt_completed_rights_v1';
  static const String _employersKey = 'wt_completed_employers_v1';
  static const String _clausesKey = 'wt_completed_clauses_v1';
  static const String _scenariosKey = 'wt_completed_scenarios_v1';
  static const String _attemptsKey = 'wt_quiz_attempts_v1';
  static const int _maxRecentTerms = 120;
  static const int _maxAttempts = 30;

  final List<String> _viewedTerms = <String>[];
  final Set<String> _completedRights = <String>{};
  final Set<String> _completedEmployers = <String>{};
  final Set<String> _completedClauses = <String>{};
  final Set<String> _completedScenarios = <String>{};
  final List<QuizAttempt> _attempts = <QuizAttempt>[];

  void _load() {
    _viewedTerms
      ..clear()
      ..addAll(_prefs.getStringList(_viewedTermsKey) ?? const <String>[]);
    _completedRights
      ..clear()
      ..addAll(_prefs.getStringList(_rightsKey) ?? const <String>[]);
    _completedEmployers
      ..clear()
      ..addAll(_prefs.getStringList(_employersKey) ?? const <String>[]);
    _completedClauses
      ..clear()
      ..addAll(_prefs.getStringList(_clausesKey) ?? const <String>[]);
    _completedScenarios
      ..clear()
      ..addAll(_prefs.getStringList(_scenariosKey) ?? const <String>[]);
    _attempts.clear();
    final String? rawAttempts = _prefs.getString(_attemptsKey);
    if (rawAttempts != null && rawAttempts.isNotEmpty) {
      try {
        final List<dynamic> decoded = jsonDecode(rawAttempts) as List<dynamic>;
        for (final dynamic item in decoded) {
          if (item is Map) {
            _attempts.add(
              QuizAttempt.fromJson(Map<String, dynamic>.from(item)),
            );
          }
        }
      } catch (_) {
        _attempts.clear();
      }
    }
  }

  // ---------------------------------------------------------------------------
  // Totals
  // ---------------------------------------------------------------------------

  int get totalRights => rightsTopics.length;
  int get totalEmployers => employerResponsibilities.length;
  int get totalClauses => agreementClauses.length;
  int get totalScenarios => workplaceScenarios.length;

  /// Rights + employer duties + clauses + scenarios + the quiz itself.
  int get totalLearningItems =>
      totalRights + totalEmployers + totalClauses + totalScenarios + 1;

  int get completedRightsCount => _completedRights.length;
  int get completedEmployersCount => _completedEmployers.length;
  int get completedClausesCount => _completedClauses.length;
  int get completedScenariosCount => _completedScenarios.length;
  int get quizDoneCount => _attempts.isEmpty ? 0 : 1;

  int get completedLearningItems =>
      completedRightsCount +
      completedEmployersCount +
      completedClausesCount +
      completedScenariosCount +
      quizDoneCount;

  double get progress =>
      (completedLearningItems / totalLearningItems).clamp(0.0, 1.0).toDouble();

  int get progressPercent => (progress * 100).round();

  int get viewedTermCount => _viewedTerms.length;

  int get savedItemsCount => _bookmarks.total;

  // ---------------------------------------------------------------------------
  // Glossary terms
  // ---------------------------------------------------------------------------

  bool isTermViewed(String id) => _viewedTerms.contains(id);

  Future<void> markTermViewed(String id) async {
    if (GlossaryData.byId(id) == null) return;
    _viewedTerms.remove(id);
    _viewedTerms.add(id);
    if (_viewedTerms.length > _maxRecentTerms) {
      _viewedTerms.removeRange(0, _viewedTerms.length - _maxRecentTerms);
    }
    await _prefs.setStringList(
      _viewedTermsKey,
      List<String>.from(_viewedTerms),
    );
    notifyListeners();
  }

  List<GlossaryTerm> recentViewedTerms({int limit = 5}) {
    return _viewedTerms.reversed
        .take(limit)
        .map(GlossaryData.byId)
        .whereType<GlossaryTerm>()
        .toList(growable: false);
  }

  // ---------------------------------------------------------------------------
  // Module completion
  // ---------------------------------------------------------------------------

  bool isRightCompleted(String id) => _completedRights.contains(id);
  bool isEmployerCompleted(String id) => _completedEmployers.contains(id);
  bool isClauseCompleted(String id) => _completedClauses.contains(id);
  bool isScenarioCompleted(String id) => _completedScenarios.contains(id);

  Future<void> markRightCompleted(String id) => _addCompleted(
    _completedRights,
    _rightsKey,
    id,
    rightsTopics.any((RightsTopic t) => t.id == id),
  );

  Future<void> markEmployerCompleted(String id) => _addCompleted(
    _completedEmployers,
    _employersKey,
    id,
    employerResponsibilities.any((EmployerResponsibility e) => e.id == id),
  );

  Future<void> markClauseCompleted(String id) => _addCompleted(
    _completedClauses,
    _clausesKey,
    id,
    agreementClauses.any((AgreementClause c) => c.id == id),
  );

  Future<void> markScenarioCompleted(String id) => _addCompleted(
    _completedScenarios,
    _scenariosKey,
    id,
    workplaceScenarios.any((WorkScenario s) => s.id == id),
  );

  Future<void> _addCompleted(
    Set<String> target,
    String key,
    String id,
    bool exists,
  ) async {
    if (!exists) return;
    if (!target.add(id)) return;
    await _prefs.setStringList(key, target.toList(growable: false));
    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // Quiz
  // ---------------------------------------------------------------------------

  List<QuizAttempt> get quizAttempts =>
      List<QuizAttempt>.unmodifiable(_attempts);

  bool get hasQuizAttempts => _attempts.isNotEmpty;

  int get quizAttemptCount => _attempts.length;

  QuizAttempt? get latestAttempt => _attempts.isEmpty ? null : _attempts.first;

  int get bestQuizPercent {
    int best = 0;
    for (final QuizAttempt attempt in _attempts) {
      if (attempt.percent > best) best = attempt.percent;
    }
    return best;
  }

  double get averageQuizPercent {
    if (_attempts.isEmpty) return 0;
    final double total = _attempts.fold<double>(
      0,
      (double sum, QuizAttempt a) => sum + a.percent,
    );
    return total / _attempts.length;
  }

  Future<void> recordQuizAttempt({
    required int score,
    required int total,
  }) async {
    final QuizAttempt attempt = QuizAttempt(
      score: score,
      total: total,
      completedAt: DateTime.now(),
    );
    _attempts.insert(0, attempt);
    if (_attempts.length > _maxAttempts) {
      _attempts.removeRange(_maxAttempts, _attempts.length);
    }
    await _prefs.setString(
      _attemptsKey,
      jsonEncode(_attempts.map((QuizAttempt a) => a.toJson()).toList()),
    );
    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // Achievements
  // ---------------------------------------------------------------------------

  List<Achievement> get achievements {
    final int activity =
        viewedTermCount +
        completedRightsCount +
        completedEmployersCount +
        completedClausesCount +
        completedScenariosCount +
        quizAttemptCount;

    Achievement build({
      required String id,
      required String title,
      required String description,
      required IconData icon,
      required bool unlocked,
      required double progress,
      required String label,
    }) {
      final double clamped = unlocked
          ? 1.0
          : progress.clamp(0.0, 1.0).toDouble();
      return Achievement(
        id: id,
        title: title,
        description: description,
        icon: icon,
        unlocked: unlocked,
        progress: clamped,
        progressLabel: label,
      );
    }

    return <Achievement>[
      build(
        id: 'first-steps',
        title: 'First Steps',
        description: 'Open your first learning topic or glossary term.',
        icon: Icons.flag_rounded,
        unlocked: activity >= 1,
        progress: activity / 1,
        label: 'Open any topic',
      ),
      build(
        id: 'word-explorer',
        title: 'Word Explorer',
        description: 'Explore 10 glossary terms.',
        icon: Icons.menu_book_rounded,
        unlocked: viewedTermCount >= 10,
        progress: viewedTermCount / 10,
        label: '$viewedTermCount / 10 terms',
      ),
      build(
        id: 'glossary-guru',
        title: 'Glossary Guru',
        description: 'Explore 50 glossary terms.',
        icon: Icons.auto_stories_rounded,
        unlocked: viewedTermCount >= 50,
        progress: viewedTermCount / 50,
        label: '$viewedTermCount / 50 terms',
      ),
      build(
        id: 'first-bookmark',
        title: 'Well Saved',
        description: 'Bookmark your first term, right or clause.',
        icon: Icons.bookmark_added_rounded,
        unlocked: savedItemsCount >= 1,
        progress: savedItemsCount / 1,
        label: '$savedItemsCount / 1 saved',
      ),
      build(
        id: 'curator',
        title: 'Knowledge Curator',
        description: 'Save 5 useful items for later.',
        icon: Icons.collections_bookmark_rounded,
        unlocked: savedItemsCount >= 5,
        progress: savedItemsCount / 5,
        label: '$savedItemsCount / 5 saved',
      ),
      build(
        id: 'rights-champion',
        title: 'Rights Champion',
        description: 'Complete all Employee Rights topics.',
        icon: Icons.verified_user_rounded,
        unlocked: completedRightsCount >= totalRights,
        progress: completedRightsCount / totalRights,
        label: '$completedRightsCount / $totalRights topics',
      ),
      build(
        id: 'duty-bound',
        title: 'Duty Bound',
        description: 'Complete all Employer Responsibilities topics.',
        icon: Icons.handshake_rounded,
        unlocked: completedEmployersCount >= totalEmployers,
        progress: completedEmployersCount / totalEmployers,
        label: '$completedEmployersCount / $totalEmployers topics',
      ),
      build(
        id: 'clause-conscious',
        title: 'Clause Conscious',
        description: 'Study 6 work agreement clauses.',
        icon: Icons.description_rounded,
        unlocked: completedClausesCount >= 6,
        progress: completedClausesCount / 6,
        label: '$completedClausesCount / 6 clauses',
      ),
      build(
        id: 'scenario-solver',
        title: 'Scenario Solver',
        description: 'Solve 5 real-life workplace scenarios.',
        icon: Icons.psychology_alt_rounded,
        unlocked: completedScenariosCount >= 5,
        progress: completedScenariosCount / 5,
        label: '$completedScenariosCount / 5 scenarios',
      ),
      build(
        id: 'quiz-starter',
        title: 'Quiz Starter',
        description: 'Complete your first workplace law quiz.',
        icon: Icons.quiz_rounded,
        unlocked: quizAttemptCount >= 1,
        progress: quizAttemptCount / 1,
        label: 'Attempt the quiz',
      ),
      build(
        id: 'sharp-mind',
        title: 'Sharp Mind',
        description: 'Score 60% or more in the quiz.',
        icon: Icons.lightbulb_rounded,
        unlocked: bestQuizPercent >= 60,
        progress: bestQuizPercent / 60,
        label: 'Best $bestQuizPercent% / 60%',
      ),
      build(
        id: 'legal-eagle',
        title: 'Legal Eagle',
        description: 'Score 90% or more in the quiz.',
        icon: Icons.emoji_events_rounded,
        unlocked: bestQuizPercent >= 90,
        progress: bestQuizPercent / 90,
        label: 'Best $bestQuizPercent% / 90%',
      ),
    ];
  }

  int get unlockedAchievements =>
      achievements.where((Achievement a) => a.unlocked).length;
}
