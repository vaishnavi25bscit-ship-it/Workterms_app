import 'package:flutter/material.dart';

import '../../models/glossary_term.dart';
import '../../models/learning_models.dart';
import '../../screens/agreements/agreement_detail_screen.dart';
import '../../screens/agreements/agreements_list_screen.dart';
import '../../screens/auth/login_screen.dart';
import '../../screens/auth/register_screen.dart';
import '../../screens/employer/employer_detail_screen.dart';
import '../../screens/employer/employer_list_screen.dart';
import '../../screens/glossary/category_screen.dart';
import '../../screens/glossary/search_screen.dart';
import '../../screens/glossary/term_detail_screen.dart';
import '../../screens/onboarding/onboarding_screen.dart';
import '../../screens/profile/edit_profile_screen.dart';
import '../../screens/progress/progress_screen.dart';
import '../../screens/quiz/quiz_result_screen.dart';
import '../../screens/quiz/quiz_screen.dart';
import '../../screens/rights/rights_detail_screen.dart';
import '../../screens/rights/rights_list_screen.dart';
import '../../screens/scenarios/scenario_detail_screen.dart';
import '../../screens/scenarios/scenarios_list_screen.dart';
import '../../screens/shell/main_shell.dart';
import '../../screens/splash/splash_screen.dart';
import 'app_routes.dart';

/// Central named-route table with a consistent fade + slide transition.
class AppRouter {
  AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final Object? args = settings.arguments;
    final Widget page;

    switch (settings.name) {
      case AppRoutes.onboarding:
        page = const OnboardingScreen();
        break;
      case AppRoutes.login:
        page = const LoginScreen();
        break;
      case AppRoutes.register:
        page = const RegisterScreen();
        break;
      case AppRoutes.home:
        page = MainShell(initialIndex: args is int ? args : 0);
        break;
      case AppRoutes.search:
        page = const SearchScreen();
        break;
      case AppRoutes.category:
        page = CategoryScreen(category: args as GlossaryCategory);
        break;
      case AppRoutes.term:
        page = TermDetailScreen(term: args as GlossaryTerm);
        break;
      case AppRoutes.rights:
        page = const RightsListScreen();
        break;
      case AppRoutes.rightsDetail:
        page = RightsDetailScreen(topic: args as RightsTopic);
        break;
      case AppRoutes.employer:
        page = const EmployerListScreen();
        break;
      case AppRoutes.employerDetail:
        page = EmployerDetailScreen(duty: args as EmployerResponsibility);
        break;
      case AppRoutes.agreements:
        page = const AgreementsListScreen();
        break;
      case AppRoutes.agreementDetail:
        page = AgreementDetailScreen(clause: args as AgreementClause);
        break;
      case AppRoutes.scenarios:
        page = const ScenariosListScreen();
        break;
      case AppRoutes.scenarioDetail:
        page = ScenarioDetailScreen(scenario: args as WorkScenario);
        break;
      case AppRoutes.quiz:
        page = const QuizScreen();
        break;
      case AppRoutes.quizResult:
        page = QuizResultScreen(result: args as QuizResult);
        break;
      case AppRoutes.progress:
        page = const ProgressScreen();
        break;
      case AppRoutes.editProfile:
        page = const EditProfileScreen();
        break;
      case AppRoutes.splash:
      default:
        page = const SplashScreen();
    }

    return PageRouteBuilder<dynamic>(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 340),
      reverseTransitionDuration: const Duration(milliseconds: 240),
      pageBuilder: (
        BuildContext context,
        Animation<double> animation,
        Animation<double> secondaryAnimation,
      ) =>
          page,
      transitionsBuilder: (
        BuildContext context,
        Animation<double> animation,
        Animation<double> secondaryAnimation,
        Widget child,
      ) {
        final Animation<double> curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.035),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );
  }

  /// Convenience guard for tests and demos: resolves the first category.
  static GlossaryCategory get defaultCategory => GlossaryCategory.contracts;
}
