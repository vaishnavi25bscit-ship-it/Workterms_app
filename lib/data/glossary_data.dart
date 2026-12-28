import '../models/glossary_term.dart';
import 'glossary/contracts_terms.dart';
import 'glossary/policies_terms.dart';
import 'glossary/rights_terms.dart';
import 'glossary/salary_terms.dart';
import 'glossary/termination_terms.dart';

/// Single entry point for all glossary content, lookup and search logic.
class GlossaryData {
  GlossaryData._();

  static final List<GlossaryTerm> all = <GlossaryTerm>[
    ...contractTerms,
    ...salaryTerms,
    ...rightsTerms,
    ...policyTerms,
    ...terminationTerms,
  ];

  static final Map<String, GlossaryTerm> _byId = <String, GlossaryTerm>{
    for (final GlossaryTerm term in all) term.id: term,
  };

  static GlossaryTerm? byId(String id) => _byId[id];

  static List<GlossaryTerm> byCategory(GlossaryCategory category) => all
      .where((GlossaryTerm term) => term.category == category)
      .toList(growable: false);

  static int countFor(GlossaryCategory category) =>
      all.where((GlossaryTerm term) => term.category == category).length;

  static List<GlossaryTerm> relatedTerms(GlossaryTerm term) => term.related
      .map(byId)
      .whereType<GlossaryTerm>()
      .toList(growable: false);

  /// Deterministic "term of the day" so every user sees the same daily term.
  static GlossaryTerm dailyTerm([DateTime? date]) {
    final DateTime now = date ?? DateTime.now();
    final int dayOfYear =
        now.difference(DateTime(now.year, 1, 1)).inDays + now.year;
    return all[dayOfYear % all.length];
  }

  /// Terms that contain every query token; ranked by relevance.
  static List<GlossaryTerm> search(String query) {
    final String normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return const <GlossaryTerm>[];
    final List<String> tokens = normalized
        .split(RegExp(r'\s+'))
        .where((String t) => t.isNotEmpty)
        .toList();
    if (tokens.isEmpty) return const <GlossaryTerm>[];

    final List<_ScoredTerm> scored = <_ScoredTerm>[];
    for (final GlossaryTerm term in all) {
      final int? score = _score(term, normalized, tokens);
      if (score != null) {
        scored.add(_ScoredTerm(term, score));
      }
    }
    scored.sort((_ScoredTerm a, _ScoredTerm b) {
      final int byScore = b.score.compareTo(a.score);
      if (byScore != 0) return byScore;
      return a.term.term.toLowerCase().compareTo(b.term.term.toLowerCase());
    });
    return scored.map((_ScoredTerm s) => s.term).toList(growable: false);
  }

  /// Quick suggestions shown while the user types. Prioritises term names.
  static List<GlossaryTerm> suggestions(String query, {int limit = 6}) {
    final String normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return const <GlossaryTerm>[];

    final List<GlossaryTerm> nameMatches = all.where((GlossaryTerm term) {
      return term.term.toLowerCase().contains(normalized);
    }).toList();
    nameMatches.sort((GlossaryTerm a, GlossaryTerm b) {
      final int aRank = _prefixRank(a.term.toLowerCase(), normalized);
      final int bRank = _prefixRank(b.term.toLowerCase(), normalized);
      if (aRank != bRank) return aRank.compareTo(bRank);
      return a.term.length.compareTo(b.term.length);
    });

    final List<GlossaryTerm> result = <GlossaryTerm>[...nameMatches];
    if (result.length < limit) {
      for (final GlossaryTerm term in search(normalized)) {
        if (result.length >= limit) break;
        if (!result.any((GlossaryTerm t) => t.id == term.id)) {
          result.add(term);
        }
      }
    }
    return result.take(limit).toList(growable: false);
  }

  static int _prefixRank(String name, String query) {
    if (name == query) return 0;
    if (name.startsWith(query)) return 1;
    final int index = name.indexOf(query);
    return index < 0 ? 3 : 2 + (index > 0 ? 0 : 1);
  }

  static int? _score(GlossaryTerm term, String query, List<String> tokens) {
    final String name = term.term.toLowerCase();
    final String shortDef = term.shortDefinition.toLowerCase();
    final String definition = term.definition.toLowerCase();
    final String simple = term.simpleExplanation.toLowerCase();
    final String category = term.category.label.toLowerCase();

    int score = 0;

    if (name == query) {
      score += 220;
    } else if (name.startsWith(query)) {
      score += 150;
    } else if (name.contains(query)) {
      score += 110;
    } else if (name.contains(query.replaceAll(' ', ''))) {
      score += 90;
    }

    for (final String token in tokens) {
      bool matched = false;
      if (_contains(name, token)) {
        score += name.startsWith(token) ? 40 : 28;
        matched = true;
      }
      if (_contains(shortDef, token)) {
        score += 18;
        matched = true;
      }
      if (_contains(category, token)) {
        score += 12;
        matched = true;
      }
      if (_contains(definition, token)) {
        score += 7;
        matched = true;
      }
      if (_contains(simple, token)) {
        score += 4;
        matched = true;
      }
      if (!matched) return null;
    }
    return score;
  }

  static bool _contains(String haystack, String token) {
    if (haystack.contains(token)) return true;
    if (token.length > 3 && token.endsWith('s')) {
      final String singular = token.substring(0, token.length - 1);
      return haystack.contains(singular);
    }
    return false;
  }
}

class _ScoredTerm {
  const _ScoredTerm(this.term, this.score);

  final GlossaryTerm term;
  final int score;
}
