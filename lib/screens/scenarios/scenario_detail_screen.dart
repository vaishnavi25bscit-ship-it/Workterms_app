import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_buttons.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/detail_hero.dart';
import '../../data/glossary_data.dart';
import '../../data/scenario_data.dart';
import '../../models/glossary_term.dart';
import '../../models/learning_models.dart';
import '../../services/progress_service.dart';

/// Interactive multiple-choice scenario with instant feedback.
class ScenarioDetailScreen extends StatefulWidget {
  const ScenarioDetailScreen({super.key, required this.scenario});

  final WorkScenario scenario;

  @override
  State<ScenarioDetailScreen> createState() => _ScenarioDetailScreenState();
}

class _ScenarioDetailScreenState extends State<ScenarioDetailScreen> {
  int? _selected;
  bool _recorded = false;

  WorkScenario get _scenario => widget.scenario;

  bool get _answered => _selected != null;
  bool get _isCorrect => _answered && _selected == _scenario.correctIndex;

  void _choose(int index) {
    if (_answered) return;
    setState(() => _selected = index);
    if (index == _scenario.correctIndex && !_recorded) {
      _recorded = true;
      context.read<ProgressService>().markScenarioCompleted(_scenario.id);
    }
  }

  void _tryAgain() {
    setState(() => _selected = null);
  }

  void _next() {
    final int current = workplaceScenarios.indexWhere(
      (WorkScenario s) => s.id == _scenario.id,
    );
    if (current >= 0 && current < workplaceScenarios.length - 1) {
      Navigator.of(context).pushReplacementNamed(
        AppRoutes.scenarioDetail,
        arguments: workplaceScenarios[current + 1],
      );
    } else {
      Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final WorkScenario scenario = _scenario;
    final Color accent = readableAccent(context, scenario.accent);
    final bool hasNext = workplaceScenarios.isNotEmpty &&
        workplaceScenarios.last.id != scenario.id;
    final List<GlossaryTerm> related = scenario.relatedTermIds
        .map(GlossaryData.byId)
        .whereType<GlossaryTerm>()
        .toList(growable: false);

    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: <Widget>[
            DetailHero(
              accent: scenario.accent,
              eyebrow: 'Scenario  •  ${scenario.category}  •  ${scenario.difficulty}',
              title: scenario.title,
              icon: scenario.icon,
              subtitle: 'Read the situation, then choose the response you think is most appropriate.',
            ),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      FadeSlideIn(
                        child: DetailSectionCard(
                          icon: Icons.theaters_rounded,
                          title: 'The situation',
                          accent: accent,
                          child: Text(
                            scenario.situation,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14,
                              height: 1.72,
                              color: palette.textPrimary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: <Widget>[
                          Icon(
                            Icons.help_center_rounded,
                            size: 20,
                            color: accent,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              scenario.question,
                              style: context.textTheme.titleMedium?.copyWith(
                                fontSize: 15.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      for (int i = 0; i < scenario.options.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _OptionCard(
                            key: Key('scenario_option_$i'),
                            index: i,
                            option: scenario.options[i],
                            selected: _selected == i,
                            answered: _answered,
                            isCorrectOption: i == scenario.correctIndex,
                            onTap: () => _choose(i),
                          ),
                        ),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 260),
                        curve: Curves.easeOutCubic,
                        alignment: Alignment.topCenter,
                        child: !_answered
                            ? const SizedBox(width: double.infinity)
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: <Widget>[
                                  const SizedBox(height: 6),
                                  _FeedbackCard(
                                    key: const Key('scenario_feedback'),
                                    correct: _isCorrect,
                                    selectedFeedback:
                                        scenario.options[_selected!].feedback,
                                    explanation: scenario.explanation,
                                  ),
                                  const SizedBox(height: 16),
                                  if (_isCorrect)
                                    PrimaryButton(
                                      key: const Key('scenario_next'),
                                      label: hasNext
                                          ? 'Next scenario'
                                          : 'Back to scenarios',
                                      icon: hasNext
                                          ? Icons.arrow_forward_rounded
                                          : Icons.grid_view_rounded,
                                      onPressed: _next,
                                    )
                                  else
                                    PrimaryButton(
                                      key: const Key('scenario_try_again'),
                                      label: 'Try again',
                                      icon: Icons.refresh_rounded,
                                      onPressed: _tryAgain,
                                    ),
                                ],
                              ),
                      ),
                      if (related.isNotEmpty) ...<Widget>[
                        const SizedBox(height: 26),
                        Row(
                          children: <Widget>[
                            Icon(Icons.hub_rounded, size: 20, color: accent),
                            const SizedBox(width: 8),
                            Text(
                              'Terms that help here',
                              style: context.textTheme.titleMedium,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 9,
                          runSpacing: 9,
                          children: related
                              .map(
                                (GlossaryTerm term) => PressScale(
                                  onTap: () => Navigator.of(context).pushNamed(
                                    AppRoutes.term,
                                    arguments: term,
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 13,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: palette.surface,
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(color: palette.border),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: <Widget>[
                                        Icon(
                                          Icons.arrow_outward_rounded,
                                          size: 14,
                                          color: accent,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          term.term,
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 12.2,
                                            fontWeight: FontWeight.w600,
                                            color: palette.textPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                      const SizedBox(height: 26),
                      Text(
                        'Educational simulation only, not legal advice. Real workplaces may need a different response based on your employer’s policy and local law.',
                        textAlign: TextAlign.center,
                        style: context.textTheme.bodySmall?.copyWith(
                          fontSize: 11.2,
                          height: 1.55,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  const _OptionCard({
    super.key,
    required this.index,
    required this.option,
    required this.selected,
    required this.answered,
    required this.isCorrectOption,
    required this.onTap,
  });

  final int index;
  final ScenarioOption option;
  final bool selected;
  final bool answered;
  final bool isCorrectOption;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;

    Color border = palette.border;
    Color background = palette.surface;
    Color letterBg = palette.surfaceAlt;
    Color letterFg = palette.textSecondary;
    Color textColor = palette.textPrimary;
    IconData? trailingIcon;
    Color? trailingColor;
    bool dimmed = false;

    if (answered) {
      if (isCorrectOption) {
        border = palette.success;
        background = palette.successSoft;
        letterBg = palette.success;
        letterFg = Colors.white;
        trailingIcon = Icons.check_circle_rounded;
        trailingColor = palette.success;
      } else if (selected) {
        border = palette.danger;
        background = palette.dangerSoft;
        letterBg = palette.danger;
        letterFg = Colors.white;
        trailingIcon = Icons.cancel_rounded;
        trailingColor = palette.danger;
      } else {
        dimmed = true;
      }
    }

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 220),
      opacity: dimmed ? 0.52 : 1,
      child: PressScale(
        onTap: answered ? null : onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: border,
              width: answered && (isCorrectOption || selected) ? 1.6 : 1.1,
            ),
            boxShadow: <BoxShadow>[
              if (!answered)
                BoxShadow(
                  color: palette.shadow,
                  blurRadius: 16,
                  offset: const Offset(0, 7),
                  spreadRadius: -8,
                ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              AnimatedContainer(
                duration: const Duration(milliseconds: 240),
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: letterBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  String.fromCharCode(65 + index),
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: letterFg,
                  ),
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Text(
                    option.text,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13.2,
                      fontWeight: FontWeight.w500,
                      height: 1.55,
                      color: textColor,
                    ),
                  ),
                ),
              ),
              if (trailingIcon != null) ...<Widget>[
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Icon(trailingIcon, size: 21, color: trailingColor),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _FeedbackCard extends StatelessWidget {
  const _FeedbackCard({
    super.key,
    required this.correct,
    required this.selectedFeedback,
    required this.explanation,
  });

  final bool correct;
  final String? selectedFeedback;
  final String explanation;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color accent = correct ? palette.success : palette.danger;
    final Color soft = correct ? palette.successSoft : palette.dangerSoft;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: soft,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accent.withValues(alpha: 0.32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(
                correct
                    ? Icons.celebration_rounded
                    : Icons.psychology_alt_rounded,
                size: 21,
                color: accent,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  correct ? 'Good call!' : 'Not quite — think again',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            correct
                ? 'That is the response most likely to protect your rights and keep things professional.'
                : (selectedFeedback ??
                    'That choice could create risk or make the situation harder to resolve. Look at the options again and try another response.'),
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.8,
              fontWeight: FontWeight.w500,
              height: 1.6,
              color: palette.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: palette.surface.withValues(alpha: context.isDark ? 0.5 : 0.72),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'WHY THIS WORKS',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 9.8,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                    color: palette.textMuted,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  explanation,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.6,
                    height: 1.65,
                    color: palette.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
