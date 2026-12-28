import 'package:flutter/material.dart';

/// The five learning categories used across the glossary.
enum GlossaryCategory {
  contracts(
    label: 'Employment Contracts',
    shortLabel: 'Contracts',
    description: 'Offer letters, clauses and the building blocks of every job agreement.',
    icon: Icons.description_rounded,
  ),
  salary(
    label: 'Salary & Benefits',
    shortLabel: 'Salary',
    description: 'Pay, allowances, deductions, retirement benefits and take-home calculations.',
    icon: Icons.payments_rounded,
  ),
  rights(
    label: 'Employee Rights',
    shortLabel: 'Rights',
    description: 'Wages, working hours, leave, safety and dignity protections at work.',
    icon: Icons.verified_user_rounded,
  ),
  policies(
    label: 'Workplace Policies',
    shortLabel: 'Policies',
    description: 'Codes of conduct, HR rules and the policies that shape office life.',
    icon: Icons.policy_rounded,
  ),
  termination(
    label: 'Termination',
    shortLabel: 'Termination',
    description: 'Resignation, notice periods, dismissals, exits and final settlements.',
    icon: Icons.logout_rounded,
  );

  const GlossaryCategory({
    required this.label,
    required this.shortLabel,
    required this.description,
    required this.icon,
  });

  final String label;
  final String shortLabel;
  final String description;
  final IconData icon;

  Color get accent {
    switch (this) {
      case GlossaryCategory.contracts:
        return const Color(0xFF1B4B8F);
      case GlossaryCategory.salary:
        return const Color(0xFF9A7A16);
      case GlossaryCategory.rights:
        return const Color(0xFF1B8A5A);
      case GlossaryCategory.policies:
        return const Color(0xFF6D4AA6);
      case GlossaryCategory.termination:
        return const Color(0xFFB0523A);
    }
  }

  Color get soft {
    switch (this) {
      case GlossaryCategory.contracts:
        return const Color(0xFFE8EFF9);
      case GlossaryCategory.salary:
        return const Color(0xFFFBF3D9);
      case GlossaryCategory.rights:
        return const Color(0xFFE4F4EB);
      case GlossaryCategory.policies:
        return const Color(0xFFF0EAF8);
      case GlossaryCategory.termination:
        return const Color(0xFFFBEDE8);
    }
  }
}

/// A single employment term with rich learning content.
@immutable
class GlossaryTerm {
  const GlossaryTerm({
    required this.id,
    required this.term,
    required this.category,
    required this.shortDefinition,
    required this.definition,
    required this.simpleExplanation,
    required this.example,
    required this.importance,
    this.related = const <String>[],
  });

  final String id;
  final String term;
  final GlossaryCategory category;

  /// One-line summary used on cards and search results.
  final String shortDefinition;

  /// Formal but readable definition.
  final String definition;

  /// Plain-language explanation.
  final String simpleExplanation;

  /// A practical workplace example.
  final String example;

  /// Why this term matters for an employee or employer.
  final String importance;

  /// IDs of related glossary terms.
  final List<String> related;

  String get searchText => '$term $shortDefinition $definition $simpleExplanation '
      '${category.label} ${category.shortLabel}';

  String get initial =>
      term.replaceAll(RegExp(r'[^A-Za-z]'), '').substring(0, 1).toUpperCase();
}

/// Compact builder used by the glossary content files.
GlossaryTerm gt(
  String id,
  String term,
  GlossaryCategory category,
  String shortDefinition,
  String definition,
  String simpleExplanation,
  String example,
  String importance, [
  List<String> related = const <String>[],
]) {
  return GlossaryTerm(
    id: id,
    term: term,
    category: category,
    shortDefinition: shortDefinition,
    definition: definition,
    simpleExplanation: simpleExplanation,
    example: example,
    importance: importance,
    related: related,
  );
}
