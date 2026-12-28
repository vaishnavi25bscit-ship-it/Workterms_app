import 'package:flutter/material.dart';

@immutable
class LawReference {
  const LawReference(this.name, this.note);

  final String name;
  final String note;
}

/// A plain-language guide to one area of employee rights in India.
@immutable
class RightsTopic {
  const RightsTopic({
    required this.id,
    required this.title,
    required this.tagline,
    required this.overview,
    required this.icon,
    required this.accent,
    required this.keyPoints,
    required this.laws,
    required this.example,
    required this.relatedTermIds,
  });

  final String id;
  final String title;
  final String tagline;
  final String overview;
  final IconData icon;
  final Color accent;
  final List<String> keyPoints;
  final List<LawReference> laws;
  final String example;
  final List<String> relatedTermIds;
}

/// One employer duty explained in simple, practical language.
@immutable
class EmployerResponsibility {
  const EmployerResponsibility({
    required this.id,
    required this.title,
    required this.tagline,
    required this.overview,
    required this.icon,
    required this.accent,
    required this.obligations,
    required this.practicalSteps,
    required this.laws,
    required this.example,
    required this.relatedTermIds,
  });

  final String id;
  final String title;
  final String tagline;
  final String overview;
  final IconData icon;
  final Color accent;
  final List<String> obligations;
  final List<String> practicalSteps;
  final List<LawReference> laws;
  final String example;
  final List<String> relatedTermIds;
}

/// A clause commonly found in an employment agreement.
@immutable
class AgreementClause {
  const AgreementClause({
    required this.id,
    required this.title,
    required this.tag,
    required this.plainMeaning,
    required this.example,
    required this.keyPoints,
    required this.watchOuts,
    required this.icon,
    required this.relatedTermIds,
    required this.accent,
  });

  final String id;
  final String title;
  final String tag;
  final String plainMeaning;
  final String example;
  final List<String> keyPoints;
  final List<String> watchOuts;
  final IconData icon;
  final List<String> relatedTermIds;
  final Color accent;
}

/// One answer option inside a real-life workplace scenario.
@immutable
class ScenarioOption {
  const ScenarioOption({
    required this.text,
    this.isCorrect = false,
    this.feedback,
  });

  final String text;
  final bool isCorrect;

  /// Optional note shown when this particular option is selected.
  final String? feedback;
}

/// An interactive workplace situation with multiple choices.
@immutable
class WorkScenario {
  const WorkScenario({
    required this.id,
    required this.title,
    required this.category,
    required this.difficulty,
    required this.icon,
    required this.accent,
    required this.situation,
    required this.question,
    required this.options,
    required this.explanation,
    required this.relatedTermIds,
  });

  final String id;
  final String title;
  final String category;
  final String difficulty;
  final IconData icon;
  final Color accent;
  final String situation;
  final String question;
  final List<ScenarioOption> options;
  final String explanation;
  final List<String> relatedTermIds;

  int get correctIndex => options.indexWhere((ScenarioOption o) => o.isCorrect);
}

/// A multiple-choice question in the workplace law quiz.
@immutable
class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.topic,
  });

  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String topic;
}

/// Persisted summary of one completed quiz attempt.
@immutable
class QuizAttempt {
  const QuizAttempt({
    required this.score,
    required this.total,
    required this.completedAt,
  });

  final int score;
  final int total;
  final DateTime completedAt;

  double get percentage => total == 0 ? 0 : score / total;
  int get percent => (percentage * 100).round();

  Map<String, dynamic> toJson() => <String, dynamic>{
        'score': score,
        'total': total,
        'completedAt': completedAt.toIso8601String(),
      };

  factory QuizAttempt.fromJson(Map<String, dynamic> json) => QuizAttempt(
        score: (json['score'] as num?)?.toInt() ?? 0,
        total: (json['total'] as num?)?.toInt() ?? 0,
        completedAt: DateTime.tryParse(json['completedAt'] as String? ?? '') ??
            DateTime.now(),
      );
}

/// In-memory result passed from the quiz to the result screen.
@immutable
class QuizResult {
  const QuizResult({
    required this.score,
    required this.total,
    required this.answers,
    required this.completedAt,
  });

  final int score;
  final int total;
  final List<int?> answers;
  final DateTime completedAt;

  int get percent => total == 0 ? 0 : (score / total * 100).round();
  int get incorrect => total - score;
}

/// A membership achievement shown on the progress dashboard.
@immutable
class Achievement {
  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.unlocked,
    required this.progress,
    required this.progressLabel,
  });

  final String id;
  final String title;
  final String description;
  final IconData icon;
  final bool unlocked;
  final double progress;
  final String progressLabel;
}
