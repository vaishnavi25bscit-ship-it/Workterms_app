import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workterms/app.dart';
import 'package:workterms/data/quiz_data.dart';
import 'package:workterms/data/scenario_data.dart';
import 'package:workterms/models/learning_models.dart';
import 'package:workterms/models/user_account.dart';
import 'package:workterms/services/auth_service.dart';
import 'package:workterms/services/settings_service.dart';

/// Phone-sized logical viewport (430 x 932) so screenshots / layouts reflect a
/// real handset instead of the default 800 x 600 test surface.
Future<void> _usePhoneViewport(WidgetTester tester) async {
  tester.view.physicalSize = const Size(430, 932);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

/// Pumps the real app and lets the animated splash timer finish so it lands on
/// the onboarding / login / home destination.
Future<void> _pumpApp(WidgetTester tester, SharedPreferences prefs) async {
  await tester.pumpWidget(WorkTermsApp(prefs: prefs));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 3000));
  await tester.pumpAndSettle();
}

/// Lets any SnackBar timer expire so it does not outlive the test.
Future<void> _flushSnackBars(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 6));
  await tester.pumpAndSettle();
}

/// Fails early with the offending stage when a widget test exception (for
/// example a layout overflow) was recorded since the previous checkpoint.
void _checkpoint(WidgetTester tester, String stage) {
  expect(tester.takeException(), isNull, reason: 'Error before: $stage');
}

Future<void> _tapKey(
  WidgetTester tester,
  String key, {
  bool settle = true,
}) async {
  final Finder finder = find.byKey(Key(key));
  expect(finder, findsOneWidget, reason: 'Key "$key" should be on screen');
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  if (settle) await tester.pumpAndSettle();
}

Future<void> _enterKey(WidgetTester tester, String key, String text) async {
  final Finder finder = find.byKey(Key(key));
  expect(finder, findsOneWidget, reason: 'Field "$key" should be on screen');
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.enterText(finder, text);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'First launch: splash → onboarding → register validation → home → search, '
    'term detail, bookmark, saved tab, logout and login',
    (WidgetTester tester) async {
      await _usePhoneViewport(tester);
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await _pumpApp(tester, prefs);

      // Splash auto-navigates to onboarding on first launch.
      expect(find.byKey(const Key('onboarding_skip')), findsOneWidget);
      expect(find.text('STEP 1 OF 3'), findsOneWidget);

      // Skip onboarding → login.
      await _tapKey(tester, 'onboarding_skip');
      expect(find.byKey(const Key('login_email')), findsOneWidget);

      // Go to registration.
      await _tapKey(tester, 'login_go_register');
      expect(find.byKey(const Key('register_name')), findsOneWidget);

      // Password visibility toggles are wired up.
      await _enterKey(tester, 'register_name', 'Riya Sharma');
      await _enterKey(tester, 'register_email', 'riya@example.com');
      await _enterKey(tester, 'register_password', 'secret123');
      await _enterKey(tester, 'register_confirm', 'secret999');
      await _tapKey(tester, 'register_password_visibility');
      await _tapKey(tester, 'register_confirm_visibility');

      // Mismatched confirmation is rejected with a clear message.
      await _tapKey(tester, 'register_submit');
      expect(find.text('Passwords do not match.'), findsOneWidget);
      expect(find.byKey(const Key('register_name')), findsOneWidget);

      // Fix the confirmation and create the account.
      await _enterKey(tester, 'register_confirm', 'secret123');
      await _tapKey(tester, 'register_submit');
      expect(find.byKey(const Key('home_search_bar')), findsOneWidget);
      expect(find.byKey(const Key('nav_home')), findsOneWidget);
      expect(prefs.getString('wt_session_email_v1'), 'riya@example.com');
      expect(prefs.getBool('wt_onboarding_completed_v1'), isTrue);

      // Search from the home dashboard.
      await _tapKey(tester, 'home_search_bar');
      expect(find.byKey(const Key('glossary_search_field')), findsOneWidget);
      await _enterKey(tester, 'glossary_search_field', 'salary');
      expect(find.byKey(const ValueKey<String>('search_result_salary')),
          findsOneWidget);
      expect(find.textContaining('results for “salary”'), findsOneWidget);

      // Open the Salary term detail, bookmark it and go back.
      await _tapKey(tester, 'search_result_salary');
      expect(find.byKey(const Key('bookmark_toggle')), findsOneWidget);
      await _tapKey(tester, 'bookmark_toggle');
      await _flushSnackBars(tester);
      expect(prefs.getStringList('wt_bookmarks_v1'), <String>['term:salary']);
      expect(prefs.getStringList('wt_viewed_terms_v1'), contains('salary'));

      await _tapKey(tester, 'detail_back');
      expect(find.byKey(const Key('glossary_search_field')), findsOneWidget);

      // Real-time search: a nonsense query shows the friendly empty state.
      await _enterKey(tester, 'glossary_search_field', 'zzxqwkvblorpt');
      expect(find.text('No matching terms found'), findsOneWidget);
      await _tapKey(tester, 'search_clear');
      expect(find.text('Recent searches'), findsOneWidget);
      expect(find.text('Salary'), findsWidgets);

      // Back to home, then open the Saved tab.
      await _tapKey(tester, 'search_back');
      await _tapKey(tester, 'nav_saved');
      expect(find.byKey(const Key('saved_item_term_salary')), findsOneWidget);
      expect(find.byKey(const Key('saved_filter_all')), findsOneWidget);

      // Filtering to a type with nothing saved shows a helpful empty state.
      await _tapKey(tester, 'saved_filter_rights');
      expect(find.text('No rights or duties saved yet'), findsOneWidget);
      await _tapKey(tester, 'saved_filter_all');
      expect(find.byKey(const Key('saved_item_term_salary')), findsOneWidget);

      // Opening the saved item and removing its bookmark updates both tabs.
      await _tapKey(tester, 'saved_item_term_salary');
      expect(find.byKey(const Key('bookmark_toggle')), findsOneWidget);
      await _tapKey(tester, 'detail_back');
      await _tapKey(tester, 'saved_item_term_salary');
      await _tapKey(tester, 'bookmark_toggle');
      await _flushSnackBars(tester);
      await _tapKey(tester, 'detail_back');
      expect(find.byKey(const Key('saved_item_term_salary')), findsNothing);
      expect(find.text('Nothing saved yet'), findsOneWidget);

      // Profile tab → logout via confirmation dialog → login screen.
      await _tapKey(tester, 'nav_profile');
      expect(find.text('Profile'), findsWidgets);
      expect(find.text('Riya Sharma'), findsWidgets);
      await _tapKey(tester, 'logout_button');
      expect(find.text('Log out of WORKTERMS?'), findsOneWidget);
      await _tapKey(tester, 'logout_cancel');
      expect(find.byKey(const Key('logout_button')), findsOneWidget);
      await _tapKey(tester, 'logout_button');
      await _tapKey(tester, 'logout_confirm');
      expect(find.byKey(const Key('login_email')), findsOneWidget);
      expect(prefs.getString('wt_session_email_v1'), isNull);

      // Wrong password is rejected, correct password signs back in.
      await _enterKey(tester, 'login_email', 'riya@example.com');
      await _enterKey(tester, 'login_password', 'wrongpass9');
      await _tapKey(tester, 'login_submit');
      expect(find.text('Incorrect email or password.'), findsOneWidget);
      expect(find.byKey(const Key('login_email')), findsOneWidget);

      await _tapKey(tester, 'login_password_visibility');
      await _enterKey(tester, 'login_password', 'secret123');
      await _tapKey(tester, 'login_submit');
      expect(find.byKey(const Key('home_search_bar')), findsOneWidget);
      expect(prefs.getString('wt_session_email_v1'), 'riya@example.com');
      // Learning progress survived the logout.
      expect(prefs.getStringList('wt_viewed_terms_v1'), contains('salary'));
    },
  );

  testWidgets(
    'Signed-in flow: Learn → scenario → quiz → progress → profile edit, '
    'theme, notifications and logout',
    (WidgetTester tester) async {
      await _usePhoneViewport(tester);
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      // Seed an onboarded, signed-in user; the app restores the session.
      final AuthService bootstrap = AuthService(prefs);
      final AuthResult registration = await bootstrap.register(
        name: 'Riya Sharma',
        email: 'riya@example.com',
        password: 'secret123',
      );
      expect(registration.success, isTrue);
      await SettingsService(prefs).completeOnboarding();
      await _pumpApp(tester, prefs);
      _checkpoint(tester, 'home after splash');

      // Splash goes straight to home for a signed-in user.
      expect(find.byKey(const Key('home_search_bar')), findsOneWidget);
      expect(find.byKey(const Key('nav_learn')), findsOneWidget);

      // ---------------- Scenarios ----------------
      await _tapKey(tester, 'nav_learn');
      _checkpoint(tester, 'learn tab');
      expect(find.byKey(const Key('learn_module_scenarios')), findsOneWidget);
      await _tapKey(tester, 'learn_module_scenarios');
      _checkpoint(tester, 'scenario list');

      final WorkScenario first = workplaceScenarios.first;
      expect(find.byKey(Key('scenario_card_${first.id}')), findsOneWidget);
      await _tapKey(tester, 'scenario_card_${first.id}');
      _checkpoint(tester, 'scenario detail');

      final int wrong =
          (first.correctIndex + 1) % first.options.length;
      await _tapKey(tester, 'scenario_option_$wrong');
      expect(find.byKey(const Key('scenario_feedback')), findsOneWidget);
      expect(find.byKey(const Key('scenario_try_again')), findsOneWidget);
      // A wrong answer does not count as solved.
      expect(prefs.getStringList('wt_completed_scenarios_v1'), isNull);

      await _tapKey(tester, 'scenario_try_again');
      expect(find.byKey(const Key('scenario_try_again')), findsNothing);
      await _tapKey(tester, 'scenario_option_${first.correctIndex}');
      expect(find.byKey(const Key('scenario_feedback')), findsOneWidget);
      expect(find.byKey(const Key('scenario_next')), findsOneWidget);
      expect(prefs.getStringList('wt_completed_scenarios_v1'),
          contains(first.id));

      // Next scenario loads; back twice returns to the Learn tab.
      await _tapKey(tester, 'scenario_next');
      expect(find.text(workplaceScenarios[1].title), findsWidgets);
      await _tapKey(tester, 'detail_back');
      expect(find.byKey(Key('scenario_card_${first.id}')), findsOneWidget);
      // The list hero may be scrolled outside the sliver cache, so use the
      // system back gesture to return to the Learn tab.
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      _checkpoint(tester, 'learn after scenarios');
      expect(find.byKey(const Key('learn_module_quiz')), findsOneWidget);

      // ---------------- Quiz ----------------
      await _tapKey(tester, 'learn_module_quiz');
      _checkpoint(tester, 'quiz intro');
      expect(find.byKey(const Key('quiz_start')), findsOneWidget);
      await _tapKey(tester, 'quiz_start');
      _checkpoint(tester, 'quiz first question');

      // Answer 15 correctly, then miss the final 5 → 75%.
      for (int i = 0; i < quizQuestions.length; i++) {
        final QuizQuestion question = quizQuestions[i];
        final int choice =
            i < 15 ? question.correctIndex : (question.correctIndex + 1) % 4;
        await _tapKey(tester, 'quiz_option_$choice');
        expect(find.byKey(const Key('quiz_feedback')), findsOneWidget);
        final bool isCorrect = choice == question.correctIndex;
        expect(
          find.text(isCorrect ? 'Correct!' : 'Not quite'),
          findsOneWidget,
        );
        await _tapKey(tester, 'quiz_next');
      }

      // Result summary.
      _checkpoint(tester, 'quiz result');
      expect(find.text('QUIZ COMPLETE'), findsOneWidget);
      expect(find.text('75%'), findsWidgets);
      expect(find.text('15 / 20'), findsWidgets);
      expect(find.text('Workplace Champion'), findsWidgets);
      expect(find.byKey(const Key('quiz_retry')), findsOneWidget);
      expect(find.byKey(const Key('quiz_back_to_learn')), findsOneWidget);

      // Progress hub reached from the result screen.
      await _tapKey(tester, 'quiz_view_progress');
      _checkpoint(tester, 'progress hub');
      expect(find.text('Progress & Achievements'), findsOneWidget);
      expect(find.text('Achievements'), findsOneWidget);
      expect(find.text('Scored 15 out of 20'), findsOneWidget);
      await tester.ensureVisible(
        find.byKey(const Key('progress_retake_quiz')),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('progress_retake_quiz')), findsOneWidget);
      await _tapKey(tester, 'detail_back');
      expect(find.byKey(const Key('learn_module_quiz')), findsOneWidget);

      // ---------------- Profile ----------------
      await _tapKey(tester, 'nav_profile');
      _checkpoint(tester, 'profile tab');
      expect(find.byKey(const Key('edit_profile_button')), findsOneWidget);
      expect(find.text('Riya Sharma'), findsWidgets);

      // Edit profile.
      await _tapKey(tester, 'edit_profile_button');
      _checkpoint(tester, 'edit profile');
      expect(find.byKey(const Key('edit_profile_name')), findsOneWidget);
      await _enterKey(tester, 'edit_profile_name', 'Riya Verma');
      await _enterKey(tester, 'edit_profile_phone', '+91 98765 43210');
      await _tapKey(tester, 'save_profile');
      _checkpoint(tester, 'profile after save');
      await _flushSnackBars(tester);
      expect(find.byKey(const Key('edit_profile_button')), findsOneWidget);
      expect(find.text('Riya Verma'), findsWidgets);
      expect(find.text('+91 98765 43210'), findsWidgets);
      expect(prefs.getString('wt_session_email_v1'), 'riya@example.com');
      expect(prefs.getString('wt_accounts_v1'), contains('Riya Verma'));

      // Theme switching.
      await _tapKey(tester, 'theme_dark');
      expect(
        tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
        ThemeMode.dark,
      );
      expect(prefs.getString('wt_settings_theme_v1'), 'dark');

      await _tapKey(tester, 'theme_light');
      expect(
        tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
        ThemeMode.light,
      );
      expect(prefs.getString('wt_settings_theme_v1'), 'light');

      // Notification preferences.
      await _tapKey(tester, 'notify_weekly_switch');
      expect(
        tester.widget<Switch>(find.byKey(const Key('notify_weekly_switch'))).value,
        isTrue,
      );
      await _tapKey(tester, 'notify_quiz_switch');
      expect(
        tester.widget<Switch>(find.byKey(const Key('notify_quiz_switch'))).value,
        isFalse,
      );
      expect(prefs.getBool('wt_settings_notify_weekly_v1'), isTrue);
      expect(prefs.getBool('wt_settings_notify_quiz_v1'), isFalse);

      // Progress shortcut from the profile.
      await _tapKey(tester, 'profile_progress_link');
      expect(find.text('Progress & Achievements'), findsOneWidget);
      await _tapKey(tester, 'detail_back');
      expect(find.byKey(const Key('logout_button')), findsOneWidget);

      // Logout returns to a clean login screen.
      await _tapKey(tester, 'logout_button');
      expect(find.text('Log out of WORKTERMS?'), findsOneWidget);
      await _tapKey(tester, 'logout_confirm');
      expect(find.byKey(const Key('login_email')), findsOneWidget);
      expect(prefs.getString('wt_session_email_v1'), isNull);
      expect(prefs.getString('wt_accounts_v1'), contains('Riya Verma'));

      // Signing back in restores the updated name.
      await _enterKey(tester, 'login_email', 'riya@example.com');
      await _enterKey(tester, 'login_password', 'secret123');
      await _tapKey(tester, 'login_submit');
      expect(find.byKey(const Key('home_search_bar')), findsOneWidget);
      expect(find.textContaining('Riya'), findsWidgets);
    },
  );
}
