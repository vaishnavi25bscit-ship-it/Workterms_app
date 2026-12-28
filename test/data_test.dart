import 'package:flutter_test/flutter_test.dart';
import 'package:workterms/data/agreement_data.dart';
import 'package:workterms/data/employer_data.dart';
import 'package:workterms/data/glossary_data.dart';
import 'package:workterms/data/quiz_data.dart';
import 'package:workterms/data/rights_data.dart';
import 'package:workterms/data/scenario_data.dart';
import 'package:workterms/models/glossary_term.dart';
import 'package:workterms/models/learning_models.dart';

void main() {
  group('Glossary content', () {
    test('has at least 100 terms with unique ids', () {
      expect(GlossaryData.all.length, greaterThanOrEqualTo(100));
      final Set<String> ids =
          GlossaryData.all.map((GlossaryTerm t) => t.id).toSet();
      expect(ids.length, GlossaryData.all.length);
    });

    test('every term has complete fields and valid category', () {
      for (final GlossaryTerm term in GlossaryData.all) {
        expect(term.id, isNotEmpty, reason: 'id');
        expect(term.term.trim(), isNotEmpty, reason: '${term.id} term');
        expect(term.shortDefinition.trim(), isNotEmpty,
            reason: '${term.id} short');
        expect(term.definition.trim(), isNotEmpty, reason: '${term.id} def');
        expect(term.simpleExplanation.trim(), isNotEmpty,
            reason: '${term.id} simple');
        expect(term.example.trim(), isNotEmpty, reason: '${term.id} example');
        expect(term.importance.trim(), isNotEmpty, reason: '${term.id} why');
        expect(GlossaryData.byCategory(term.category), contains(term));
      }
    });

    test('all categories are populated and related ids resolve', () {
      for (final GlossaryCategory category in GlossaryCategory.values) {
        expect(GlossaryData.countFor(category), greaterThan(0),
            reason: category.name);
      }
      for (final GlossaryTerm term in GlossaryData.all) {
        for (final String relatedId in term.related) {
          expect(GlossaryData.byId(relatedId), isNotNull,
              reason: '${term.id} -> $relatedId');
          expect(relatedId, isNot(term.id));
        }
        expect(GlossaryData.byId(term.id), term);
      }
    });

    test('byCategory only returns terms of that category', () {
      for (final GlossaryCategory category in GlossaryCategory.values) {
        final List<GlossaryTerm> terms = GlossaryData.byCategory(category);
        expect(terms.every((GlossaryTerm t) => t.category == category), isTrue);
        expect(GlossaryData.countFor(category), terms.length);
      }
    });

    test('daily term is deterministic for the same date', () {
      final DateTime date = DateTime(2026, 3, 14);
      expect(
        GlossaryData.dailyTerm(date).id,
        GlossaryData.dailyTerm(DateTime(2026, 3, 14, 23, 59)).id,
      );
      expect(GlossaryData.all, contains(GlossaryData.dailyTerm(date)));
    });
  });

  group('Glossary search', () {
    test('empty or whitespace queries return no results', () {
      expect(GlossaryData.search(''), isEmpty);
      expect(GlossaryData.search('   '), isEmpty);
      expect(GlossaryData.suggestions(''), isEmpty);
    });

    test('finds exact and partial name matches with best match first', () {
      final GlossaryTerm sample = GlossaryData.all.firstWhere(
        (GlossaryTerm t) => t.term.contains(' '),
      );
      final List<GlossaryTerm> results = GlossaryData.search(sample.term);
      expect(results, isNotEmpty);
      expect(results.first.id, sample.id);
      expect(
        GlossaryData.search(sample.term.toLowerCase()).first.id,
        sample.id,
      );
    });

    test('multi-word queries require every token to match somewhere', () {
      final List<GlossaryTerm> results =
          GlossaryData.search('salary pf contribution');
      for (final GlossaryTerm term in results) {
        final String blob = <String>[
          term.term,
          term.shortDefinition,
          term.definition,
          term.simpleExplanation,
          term.category.label,
        ].join(' ').toLowerCase();
        expect(blob.contains('salary'), isTrue, reason: term.id);
        expect(blob.contains('pf'), isTrue, reason: term.id);
        expect(blob.contains('contribution'), isTrue, reason: term.id);
      }
    });

    test('plural token matches singular content', () {
      expect(GlossaryData.search('salaries'), isNotEmpty);
      expect(GlossaryData.search('benefits'), isNotEmpty);
    });

    test('nonsense query returns no results', () {
      expect(GlossaryData.search('zzxqwkvblorpt'), isEmpty);
      expect(GlossaryData.suggestions('zzxqwkvblorpt'), isEmpty);
    });

    test('suggestions are limited and prioritise name matches', () {
      final List<GlossaryTerm> suggestions =
          GlossaryData.suggestions('leave', limit: 4);
      expect(suggestions.length, lessThanOrEqualTo(4));
      expect(suggestions, isNotEmpty);
      expect(suggestions.first.term.toLowerCase().contains('leave'), isTrue);
      final List<GlossaryTerm> prefix = GlossaryData.suggestions('pro');
      expect(prefix, isNotEmpty);
      expect(prefix.first.term.toLowerCase().contains('pro'), isTrue);
    });
  });

  group('Learning modules', () {
    test('rights topics are valid and relate to glossary terms', () {
      expect(rightsTopics.length, 6);
      final Set<String> ids = <String>{};
      for (final RightsTopic topic in rightsTopics) {
        expect(ids.add(topic.id), isTrue, reason: topic.id);
        expect(topic.title.trim(), isNotEmpty);
        expect(topic.tagline.trim(), isNotEmpty);
        expect(topic.overview.trim(), isNotEmpty);
        expect(topic.keyPoints.length, greaterThanOrEqualTo(3));
        expect(topic.laws, isNotEmpty);
        expect(topic.example.trim(), isNotEmpty);
        for (final String termId in topic.relatedTermIds) {
          expect(GlossaryData.byId(termId), isNotNull,
              reason: '${topic.id} -> $termId');
        }
      }
    });

    test('employer responsibilities are valid and relate to terms', () {
      expect(employerResponsibilities.length, 6);
      final Set<String> ids = <String>{};
      for (final EmployerResponsibility duty in employerResponsibilities) {
        expect(ids.add(duty.id), isTrue, reason: duty.id);
        expect(duty.title.trim(), isNotEmpty);
        expect(duty.overview.trim(), isNotEmpty);
        expect(duty.obligations.length, greaterThanOrEqualTo(3));
        expect(duty.practicalSteps.length, greaterThanOrEqualTo(2));
        expect(duty.laws, isNotEmpty);
        for (final String termId in duty.relatedTermIds) {
          expect(GlossaryData.byId(termId), isNotNull,
              reason: '${duty.id} -> $termId');
        }
      }
    });

    test('agreement clauses are valid and relate to terms', () {
      expect(agreementClauses.length, 12);
      final Set<String> ids = <String>{};
      for (final AgreementClause clause in agreementClauses) {
        expect(ids.add(clause.id), isTrue, reason: clause.id);
        expect(clause.title.trim(), isNotEmpty);
        expect(clause.plainMeaning.trim(), isNotEmpty);
        expect(clause.example.trim(), isNotEmpty);
        expect(clause.keyPoints.length, greaterThanOrEqualTo(2));
        expect(clause.watchOuts.length, greaterThanOrEqualTo(1));
        for (final String termId in clause.relatedTermIds) {
          expect(GlossaryData.byId(termId), isNotNull,
              reason: '${clause.id} -> $termId');
        }
      }
    });

    test('scenarios each have exactly one correct option', () {
      expect(workplaceScenarios.length, 12);
      final Set<String> ids = <String>{};
      for (final WorkScenario scenario in workplaceScenarios) {
        expect(ids.add(scenario.id), isTrue, reason: scenario.id);
        expect(scenario.options.length, greaterThanOrEqualTo(3),
            reason: scenario.id);
        final int correctCount = scenario.options
            .where((ScenarioOption o) => o.isCorrect)
            .length;
        expect(correctCount, 1, reason: scenario.id);
        expect(scenario.correctIndex, greaterThanOrEqualTo(0));
        expect(scenario.correctIndex, lessThan(scenario.options.length));
        expect(scenario.explanation.trim(), isNotEmpty);
        for (final String termId in scenario.relatedTermIds) {
          expect(GlossaryData.byId(termId), isNotNull,
              reason: '${scenario.id} -> $termId');
        }
      }
    });

    test('quiz has 20 valid questions with unique ids', () {
      expect(quizQuestions.length, 20);
      final Set<String> ids = <String>{};
      for (final QuizQuestion question in quizQuestions) {
        expect(ids.add(question.id), isTrue, reason: question.id);
        expect(question.question.trim(), isNotEmpty);
        expect(question.options.length, 4, reason: question.id);
        expect(question.options.toSet().length, 4, reason: question.id);
        expect(question.correctIndex, inInclusiveRange(0, 3));
        expect(question.explanation.trim(), isNotEmpty);
        expect(question.topic.trim(), isNotEmpty);
      }
    });
  });
}
