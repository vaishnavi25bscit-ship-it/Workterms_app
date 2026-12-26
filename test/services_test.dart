import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workterms/core/utils/validators.dart';
import 'package:workterms/data/agreement_data.dart';
import 'package:workterms/data/employer_data.dart';
import 'package:workterms/data/glossary_data.dart';
import 'package:workterms/data/rights_data.dart';
import 'package:workterms/data/scenario_data.dart';
import 'package:workterms/models/learning_models.dart';
import 'package:workterms/services/auth_service.dart';
import 'package:workterms/services/bookmark_service.dart';
import 'package:workterms/services/progress_service.dart';
import 'package:workterms/services/search_history_service.dart';
import 'package:workterms/services/settings_service.dart';

Future<SharedPreferences> freshPrefs([Map<String, Object>? values]) async {
  SharedPreferences.setMockInitialValues(values ?? <String, Object>{});
  return SharedPreferences.getInstance();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Validators', () {
    test('names', () {
      expect(Validators.name(''), isNotNull);
      expect(Validators.name('A'), isNotNull);
      expect(Validators.name('Riya123'), isNotNull);
      expect(Validators.name('Riya Sharma'), isNull);
      expect(Validators.name("D'Souza"), isNull);
    });

    test('emails', () {
      expect(Validators.email(''), isNotNull);
      expect(Validators.email('not-an-email'), isNotNull);
      expect(Validators.email('a@b'), isNotNull);
      expect(Validators.email('riya@example.com'), isNull);
    });

    test('passwords', () {
      expect(Validators.password(''), isNotNull);
      expect(Validators.password('short1'), isNotNull);
      expect(Validators.password('onlyletters'), isNotNull);
      expect(Validators.password('12345678'), isNotNull);
      expect(Validators.password('secret123'), isNull);
      expect(Validators.confirmPassword('secret123', 'secret123'), isNull);
      expect(Validators.confirmPassword('secret124', 'secret123'), isNotNull);
      expect(Validators.loginPassword('abc'), isNotNull);
      expect(Validators.loginPassword('secret'), isNull);
    });

    test('optional phone', () {
      expect(Validators.phoneOptional(''), isNull);
      expect(Validators.phoneOptional('12'), isNotNull);
      expect(Validators.phoneOptional('+91 98765 43210'), isNull);
    });

    test('weak password helper agrees with validators', () {
      expect(AuthService.isStrongPassword('secret123'), isTrue);
      expect(AuthService.isStrongPassword('password'), isFalse);
      expect(AuthService.isStrongPassword('1234567'), isFalse);
    });
  });

  group('AuthService', () {
    test('registers, hashes password and starts a session', () async {
      final SharedPreferences prefs = await freshPrefs();
      final AuthService auth = AuthService(prefs);

      final result = await auth.register(
        name: '  Riya   Sharma ',
        email: 'Riya@Example.com',
        password: 'secret123',
      );

      expect(result.success, isTrue);
      expect(auth.isAuthenticated, isTrue);
      expect(auth.currentUser!.name, 'Riya Sharma');
      expect(auth.currentUser!.email, 'riya@example.com');
      expect(auth.currentUser!.initials, 'RS');
      expect(auth.currentUser!.firstName, 'Riya');
      expect(auth.currentUser!.passwordHash, isNot('secret123'));
      expect(auth.currentUser!.passwordHash.length, 64);
      expect(auth.currentUser!.salt, isNotEmpty);

      final String raw = prefs.getString('wt_accounts_v1')!;
      expect(raw.contains('secret123'), isFalse);
      final Map<String, dynamic> decoded =
          jsonDecode(raw) as Map<String, dynamic>;
      expect(decoded.containsKey('riya@example.com'), isTrue);
      expect(prefs.getString('wt_session_email_v1'), 'riya@example.com');
    });

    test('rejects duplicate accounts and invalid input', () async {
      final SharedPreferences prefs = await freshPrefs();
      final AuthService auth = AuthService(prefs);

      expect(
        (await auth.register(name: 'A', email: 'a@b.com', password: 'secret123'))
            .success,
        isFalse,
      );
      expect(
        (await auth.register(
                name: 'Riya', email: 'bad', password: 'secret123'))
            .success,
        isFalse,
      );
      expect(
        (await auth.register(
                name: 'Riya', email: 'a@b.com', password: 'password'))
            .success,
        isFalse,
      );
      expect(
        (await auth.register(
                name: 'Riya', email: 'a@b.com', password: 'secret123'))
            .success,
        isTrue,
      );
      final dup = await auth.register(
        name: 'Other',
        email: 'A@B.com',
        password: 'another123',
      );
      expect(dup.success, isFalse);
      expect(dup.message, contains('already exists'));
      expect(auth.accountCount, 1);
    });

    test('login checks credentials and session can be restored', () async {
      final SharedPreferences prefs = await freshPrefs();
      final AuthService auth = AuthService(prefs);
      await auth.register(
        name: 'Riya Sharma',
        email: 'riya@example.com',
        password: 'secret123',
      );
      await auth.logout();
      expect(auth.isAuthenticated, isFalse);
      expect(auth.currentUser, isNull);
      expect(prefs.getString('wt_session_email_v1'), isNull);

      final wrong = await auth.login(
        email: 'riya@example.com',
        password: 'wrongpass1',
      );
      expect(wrong.success, isFalse);
      expect(auth.isAuthenticated, isFalse);
      expect(
        (await auth.login(email: 'nobody@example.com', password: 'secret123'))
            .success,
        isFalse,
      );

      final ok = await auth.login(
        email: 'RIYA@example.com',
        password: 'secret123',
      );
      expect(ok.success, isTrue);
      expect(ok.message, contains('Riya'));

      // A brand new service instance restores the persisted session.
      final AuthService restored = AuthService(prefs);
      expect(restored.isAuthenticated, isTrue);
      expect(restored.currentUser!.email, 'riya@example.com');
    });

    test('different accounts get different salts and hashes', () async {
      final SharedPreferences prefs = await freshPrefs();
      final AuthService auth = AuthService(prefs);
      await auth.register(
        name: 'One User',
        email: 'one@example.com',
        password: 'secret123',
      );
      final String hash1 = auth.currentUser!.passwordHash;
      final String salt1 = auth.currentUser!.salt;
      await auth.register(
        name: 'Two User',
        email: 'two@example.com',
        password: 'secret123',
      );
      expect(auth.currentUser!.salt, isNot(salt1));
      expect(auth.currentUser!.passwordHash, isNot(hash1));
    });

    test('updateProfile edits fields, supports email change, validates', () async {
      final SharedPreferences prefs = await freshPrefs();
      final AuthService auth = AuthService(prefs);
      await auth.register(
        name: 'Riya Sharma',
        email: 'riya@example.com',
        password: 'secret123',
      );

      expect(
        (await auth.updateProfile(
                name: 'R', email: 'riya@example.com', phone: ''))
            .success,
        isFalse,
      );
      expect(
        (await auth.updateProfile(
                name: 'Riya', email: 'bad', phone: ''))
            .success,
        isFalse,
      );
      expect(
        (await auth.updateProfile(
                name: 'Riya', email: 'riya@example.com', phone: '12'))
            .success,
        isFalse,
      );

      final ok = await auth.updateProfile(
        name: 'Riya Verma',
        email: 'riya.verma@example.com',
        phone: '+91 98765 43210',
      );
      expect(ok.success, isTrue);
      expect(auth.currentUser!.name, 'Riya Verma');
      expect(auth.currentUser!.email, 'riya.verma@example.com');
      expect(auth.currentUser!.phone, '+91 98765 43210');

      // Session follows the new email, old email no longer logs in.
      expect(prefs.getString('wt_session_email_v1'), 'riya.verma@example.com');
      final AuthService restored = AuthService(prefs);
      expect(restored.currentUser!.email, 'riya.verma@example.com');
      await restored.logout();
      expect(
        (await restored.login(
                email: 'riya@example.com', password: 'secret123'))
            .success,
        isFalse,
      );
      expect(
        (await restored.login(
                email: 'riya.verma@example.com', password: 'secret123'))
            .success,
        isTrue,
      );
    });

    test('updateProfile blocks taking another account email', () async {
      final SharedPreferences prefs = await freshPrefs();
      final AuthService auth = AuthService(prefs);
      await auth.register(
          name: 'One User', email: 'one@example.com', password: 'secret123');
      await auth.register(
          name: 'Two User', email: 'two@example.com', password: 'secret123');
      final res = await auth.updateProfile(
        name: 'Two User',
        email: 'one@example.com',
        phone: '',
      );
      expect(res.success, isFalse);
      expect(auth.currentUser!.email, 'two@example.com');
    });
  });

  group('BookmarkService', () {
    test('toggles, counts, lists and persists', () async {
      final SharedPreferences prefs = await freshPrefs();
      final BookmarkService bookmarks = BookmarkService(prefs);
      expect(bookmarks.total, 0);

      final String termId = GlossaryData.all.first.id;
      final String rightId = rightsTopics.first.id;
      final String clauseId = agreementClauses.first.id;

      expect(await bookmarks.toggle(BookmarkType.term, termId), isTrue);
      expect(await bookmarks.toggle(BookmarkType.right, rightId), isTrue);
      expect(await bookmarks.toggle(BookmarkType.clause, clauseId), isTrue);
      expect(bookmarks.total, 3);
      expect(bookmarks.countOf(BookmarkType.term), 1);
      expect(bookmarks.countOf(BookmarkType.right), 1);
      expect(bookmarks.countOf(BookmarkType.clause), 1);
      expect(bookmarks.isSaved(BookmarkType.term, termId), isTrue);
      expect(bookmarks.idsOf(BookmarkType.term), <String>[termId]);
      expect(bookmarks.idsOf(BookmarkType.right), <String>[rightId]);

      expect(
        prefs.getStringList('wt_bookmarks_v1'),
        <String>['term:$termId', 'right:$rightId', 'clause:$clauseId'],
      );

      final BookmarkService restored = BookmarkService(prefs);
      expect(restored.total, 3);
      expect(restored.isSaved(BookmarkType.clause, clauseId), isTrue);

      expect(await bookmarks.toggle(BookmarkType.term, termId), isFalse);
      expect(bookmarks.total, 2);
      expect(bookmarks.isSaved(BookmarkType.term, termId), isFalse);

      await bookmarks.clearAll();
      expect(bookmarks.total, 0);
      expect(BookmarkService(prefs).total, 0);
    });

    test('BookmarkType.fromKey round trips', () {
      for (final BookmarkType type in BookmarkType.values) {
        expect(BookmarkType.fromKey(type.key), type);
      }
      expect(BookmarkType.fromKey('other'), isNull);
    });
  });

  group('ProgressService', () {
    test('starts empty with zero percent', () async {
      final SharedPreferences prefs = await freshPrefs();
      final ProgressService progress =
          ProgressService(prefs, BookmarkService(prefs));
      expect(progress.completedLearningItems, 0);
      expect(progress.progressPercent, 0);
      expect(progress.viewedTermCount, 0);
      expect(progress.unlockedAchievements, 0);
      expect(progress.hasQuizAttempts, isFalse);
      expect(progress.totalLearningItems,
          rightsTopics.length +
              employerResponsibilities.length +
              agreementClauses.length +
              workplaceScenarios.length +
              1);
      expect(progress.achievements.length, 12);
      expect(progress.bestQuizPercent, 0);
      expect(progress.averageQuizPercent, 0);
    });

    test('viewed terms track order, ignore unknown ids and persist', () async {
      final SharedPreferences prefs = await freshPrefs();
      final ProgressService progress =
          ProgressService(prefs, BookmarkService(prefs));
      final List<String> ids =
          GlossaryData.all.take(12).map((t) => t.id).toList();

      for (final String id in ids) {
        await progress.markTermViewed(id);
      }
      await progress.markTermViewed('does-not-exist');
      await progress.markTermViewed(ids.first); // moves to most recent
      expect(progress.viewedTermCount, 12);
      expect(progress.recentViewedTerms(limit: 3).first.id, ids.first);
      expect(progress.recentViewedTerms(limit: 100).length, 12);

      final ProgressService restored =
          ProgressService(prefs, BookmarkService(prefs));
      expect(restored.viewedTermCount, 12);
      expect(restored.isTermViewed(ids[1]), isTrue);
    });

    test('marks each module once, ignores unknown ids and computes percent',
        () async {
      final SharedPreferences prefs = await freshPrefs();
      final ProgressService progress =
          ProgressService(prefs, BookmarkService(prefs));
      final int total = progress.totalLearningItems;

      await progress.markRightCompleted(rightsTopics.first.id);
      await progress.markRightCompleted(rightsTopics.first.id);
      await progress.markRightCompleted('nope');
      await progress.markEmployerCompleted(employerResponsibilities.first.id);
      await progress.markClauseCompleted(agreementClauses.first.id);
      await progress.markScenarioCompleted(workplaceScenarios.first.id);

      expect(progress.completedRightsCount, 1);
      expect(progress.completedEmployersCount, 1);
      expect(progress.completedClausesCount, 1);
      expect(progress.completedScenariosCount, 1);
      expect(progress.completedLearningItems, 4);
      expect(progress.progressPercent, (4 / total * 100).round());

      await progress.recordQuizAttempt(score: 15, total: 20);
      expect(progress.quizDoneCount, 1);
      expect(progress.completedLearningItems, 5);
      expect(progress.hasQuizAttempts, isTrue);
      expect(progress.bestQuizPercent, 75);
    });

    test('completing everything reaches 100 percent and unlocks badges',
        () async {
      final SharedPreferences prefs = await freshPrefs();
      final BookmarkService bookmarks = BookmarkService(prefs);
      final ProgressService progress = ProgressService(prefs, bookmarks);

      for (final String id in GlossaryData.all.take(50).map((t) => t.id)) {
        await progress.markTermViewed(id);
      }
      for (final t in rightsTopics) {
        await progress.markRightCompleted(t.id);
      }
      for (final e in employerResponsibilities) {
        await progress.markEmployerCompleted(e.id);
      }
      for (final c in agreementClauses) {
        await progress.markClauseCompleted(c.id);
      }
      for (final s in workplaceScenarios) {
        await progress.markScenarioCompleted(s.id);
      }
      await progress.recordQuizAttempt(score: 19, total: 20);
      for (final t in GlossaryData.all.take(5)) {
        await bookmarks.toggle(BookmarkType.term, t.id);
      }

      expect(progress.completedLearningItems, progress.totalLearningItems);
      expect(progress.progressPercent, 100);
      expect(progress.unlockedAchievements, 12);
      expect(
        progress.achievements.every((a) => a.unlocked && a.progress == 1.0),
        isTrue,
      );
      expect(progress.bestQuizPercent, 95);

      final Set<String> ids =
          progress.achievements.map((a) => a.id).toSet();
      expect(ids.length, 12);
    });

    test('quiz attempts are newest-first, capped and persisted', () async {
      final SharedPreferences prefs = await freshPrefs();
      final ProgressService progress =
          ProgressService(prefs, BookmarkService(prefs));
      for (int i = 1; i <= 35; i++) {
        await progress.recordQuizAttempt(score: i, total: 40);
      }
      expect(progress.quizAttemptCount, 30);
      expect(progress.quizAttempts.first.score, 35);
      expect(progress.quizAttempts.last.score, 6);
      expect(progress.bestQuizPercent, (35 / 40 * 100).round());
      final double expectedAverage = progress.quizAttempts
              .map((QuizAttempt a) => a.percent)
              .reduce((int a, int b) => a + b) /
          progress.quizAttempts.length;
      expect(
        progress.averageQuizPercent,
        closeTo(expectedAverage, 0.001),
      );
      expect(progress.averageQuizPercent, closeTo(51.47, 0.05));

      final ProgressService restored =
          ProgressService(prefs, BookmarkService(prefs));
      expect(restored.quizAttemptCount, 30);
      expect(restored.quizAttempts.first.score, 35);
      expect(restored.quizAttempts.first.percent, 88);
    });

    test('saved count is driven by bookmarks service', () async {
      final SharedPreferences prefs = await freshPrefs();
      final BookmarkService bookmarks = BookmarkService(prefs);
      final ProgressService progress = ProgressService(prefs, bookmarks);
      int notifications = 0;
      progress.addListener(() => notifications++);
      expect(progress.savedItemsCount, 0);
      await bookmarks.toggle(BookmarkType.term, GlossaryData.all.first.id);
      expect(progress.savedItemsCount, 1);
      expect(notifications, 1);
      expect(progress.unlockedAchievements, 1);
      await bookmarks.toggle(BookmarkType.term, GlossaryData.all.first.id);
      expect(progress.savedItemsCount, 0);
      expect(notifications, 2);
      progress.dispose();
    });
  });

  group('SearchHistoryService', () {
    test('adds newest-first, dedupes, caps at 8 and persists', () async {
      final SharedPreferences prefs = await freshPrefs();
      final SearchHistoryService history = SearchHistoryService(prefs);
      expect(history.isEmpty, isTrue);

      await history.add('   ');
      expect(history.isEmpty, isTrue);

      for (int i = 0; i < 10; i++) {
        await history.add('query $i');
      }
      expect(history.history.length, 8);
      expect(history.history.first, 'query 9');
      expect(history.history.last, 'query 2');

      await history.add('Query 5');
      expect(history.history.length, 8);
      expect(history.history.first, 'Query 5');
      expect(
        history.history.where((String q) => q.toLowerCase() == 'query 5').length,
        1,
      );

      final SearchHistoryService restored = SearchHistoryService(prefs);
      expect(restored.history, history.history);

      await history.remove('Query 5');
      expect(history.history.contains('Query 5'), isFalse);
      await history.clear();
      expect(history.isEmpty, isTrue);
      expect(SearchHistoryService(prefs).isEmpty, isTrue);
    });
  });

  group('SettingsService', () {
    test('defaults and persisted theme/notifications/onboarding', () async {
      final SharedPreferences prefs = await freshPrefs();
      final SettingsService settings = SettingsService(prefs);
      expect(settings.themeMode, ThemeMode.light);
      expect(settings.quizReminders, isTrue);
      expect(settings.newTermAlerts, isTrue);
      expect(settings.weeklySummary, isFalse);
      expect(settings.onboardingCompleted, isFalse);

      await settings.setThemeMode(ThemeMode.dark);
      await settings.setQuizReminders(false);
      await settings.setNewTermAlerts(false);
      await settings.setWeeklySummary(true);
      await settings.completeOnboarding();

      expect(prefs.getString('wt_settings_theme_v1'), 'dark');
      final SettingsService restored = SettingsService(prefs);
      expect(restored.themeMode, ThemeMode.dark);
      expect(restored.quizReminders, isFalse);
      expect(restored.newTermAlerts, isFalse);
      expect(restored.weeklySummary, isTrue);
      expect(restored.onboardingCompleted, isTrue);

      await restored.setThemeMode(ThemeMode.system);
      expect(SettingsService(prefs).themeMode, ThemeMode.system);
      await restored.resetOnboarding();
      expect(SettingsService(prefs).onboardingCompleted, isFalse);
    });
  });
}
