# WORKTERMS

### Understand Your Work, Know Your Rights.

WORKTERMS is a premium LegalTech learning application built with Flutter. It
explains employment terms, Indian employee rights, employer responsibilities,
work-agreement clauses, and real-life workplace situations in plain, everyday
language — with examples, instant-feedback practice, bookmarks, and local
progress tracking.

> **Document scope:** every identifier, count, command, and release value below
> was checked against the project files, build outputs, or test results on
> 24 December 2026. A longer technical reference is in
> [`docs/APPLICATION_OVERVIEW.md`](docs/APPLICATION_OVERVIEW.md).

---

## 1. Application Overview & Identity

### What WORKTERMS is

WORKTERMS is a local-first Flutter application for Android and the web. It is a
study companion for the workplace: look up an unfamiliar term, read a
plain-language guide, test your understanding, save what matters, and track
what you have completed.

The app contains **131 glossary terms**, **6 Employee Rights topics**,
**6 Employer Responsibilities topics**, **12 work-agreement clause lessons**,
**12 interactive workplace scenarios**, and a **20-question quiz** with
explanations and full answer review. All of it is included in the app and works
without an internet connection on Android.

### Verified identity

| Item | Value |
| --- | --- |
| Application name | **WORKTERMS** |
| Tagline | **Understand Your Work, Know Your Rights** |
| Dart / Flutter package name | `workterms` |
| Android application ID | **`com.workterms.workterms`** |
| Android namespace | `com.workterms.workterms` |
| Main activity | `com.workterms.workterms.MainActivity` |
| Version | `1.0.0+1` (`versionName 1.0.0`, `versionCode 1`) |
| Android label | WORKTERMS |
| Web app name | WORKTERMS |

### Platforms and toolchain

| Item | Verified value |
| --- | --- |
| Platforms in the project | Android (`android/`) and Web (`web/`) |
| Flutter / Dart | Flutter 3.47.8 stable · Dart 3.13.7 |
| Android minSdk | 24 |
| Android targetSdk / compileSdk | 36 / 36 |
| Java / Kotlin bytecode target | 17 / 17 |
| Android Gradle Plugin | 9.1.0 |
| Gradle wrapper | 9.3.1 |
| Kotlin plugin | 2.4.0 |
| State management | `provider` (`ChangeNotifier`) |
| Local storage | `shared_preferences` |
| Password hashing | `crypto` (SHA-256 with a random per-account salt) |
| Web download helper | `web` package (browser download anchor) |
| Design system | Navy · White · Gold, bundled Poppins typography, rounded cards, finite animations, responsive layouts |

### Android permissions

The merged release APK declares only:

- `com.workterms.workterms.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`
  (an Android-generated internal broadcast permission)

No `INTERNET`, storage, camera, location, or contacts permission is requested.
On Android the app works fully offline. On the web, the browser only needs
network access to load the app from its local server and to download the APK
when the user taps the download button.

### Main purpose and objectives

1. Explain employment terminology without legal jargon.
2. Raise awareness of employee rights in India across wages, hours, leave,
   safety, dignity, and social security.
3. Clarify what employers are expected to do about fair treatment, timely
   wages, safety, benefits, harassment, and grievances.
4. Help candidates read agreement clauses before signing.
5. Let learners practise real workplace decisions and check their knowledge.
6. Keep useful terms, rights, and clauses saved for quick revisiting.
7. Persist learning progress and achievements locally, without an online
   account or tracking.

### Problems it solves

- Employment contracts and HR policies are difficult to interpret without
  legal training.
- Employees and job seekers may not know which protections apply to pay,
  hours, leave, safety, and social security.
- Clauses such as notice period, non-compete, confidentiality, and deductions
  can have practical effects that are easy to miss before signing.
- Knowing a definition is not enough; people need examples, scenarios, and
  explanations of what to do.
- Learning tools often require accounts or connectivity; WORKTERMS keeps
  accounts and progress on the device.

### Major benefits

- Plain-language explanations with definitions, simple meanings, examples,
  importance notes, Indian context, and related terms.
- One connected learning space: glossary, rights, employer duties, agreements,
  scenarios, quiz, saved items, and progress.
- Real-time ranked search with suggestions and persistent recent searches.
- Offline-first Android use and a responsive web build.
- Local salted-hash authentication; no analytics, ads, or remote backend.
- Signed Android release APK and a web "Download Android APK" button.

---

## 2. Target Users, Benefits & User Journey

### Target users

| User group | Why they use WORKTERMS | Features that serve them |
| --- | --- | --- |
| **Employees** | To understand salary, hours, leave, safety, benefits, dignity at work, and exit rules. | Employee Rights, Employer Responsibilities, 131-term glossary, agreement clauses, scenarios, bookmarks, progress percentage and badges. |
| **Job seekers** | To evaluate offer letters and contracts and compare pay and conditions before signing. | Offer letter, CTC, salary structure, probation, notice period, non-compete, confidentiality, IP, bond, and other contract terms; 12 agreement-clause lessons; bookmarking. |
| **Graduates and first-time job seekers** | To learn workplace basics without prior legal knowledge. | Three illustrated onboarding pages, plain-language examples, scenarios, the 20-question quiz with instant explanations, and achievements. |

The Employer Responsibilities module also makes the app useful to team leads,
supervisors, and small-business employers who want a plain-language view of
expected workplace obligations.

### How users benefit

- **Employees** can look up a payslip item or leave rule, read the related
  right and employer duty, save it, and revisit it later.
- **Job seekers** can study clauses and salary terms before accepting an offer,
  save clauses for negotiation time, and test their understanding.
- **Graduates** can start with onboarding, learn from examples, practise
  decisions in scenarios, and build confidence through the quiz.
- **Every user** gets a private, local record of saved items, completed
  milestones, achievements, quiz history, theme, and reminder settings.

### Main user journey

```text
FIRST LAUNCH
Splash (animated, auto-navigates after 2.8 s)
   → Onboarding (3 pages; Skip or Get Started)
       → Login or Register
           → Home dashboard

RETURNING LAUNCH
Splash → Home (signed in) or Login (signed out)
Onboarding is skipped after wt_onboarding_completed_v1 is true.

HOME DASHBOARD
   ├─ Search bar → Search: live ranked results, suggestions, history,
   │                 highlights, friendly no-results message
   ├─ Term of the Day → term detail → bookmark / mark viewed
   ├─ Learning journey card → Progress & Achievements
   ├─ Explore categories → Category → term detail
   └─ Recently viewed → reopen a term

NAVIGATION: Home · Glossary · Learn · Saved · Profile
(phone bottom bar; side rail on wide screens)

   ├─ GLOSSARY
   │    Five categories → terms → detail with definition, simple explanation,
   │    practical example, importance, Indian context, related terms
   │    → bookmark toggle → viewed history
   │
   ├─ LEARN
   │    ├─ Employee Rights (6) → keys points, laws, example → complete
   │    ├─ Employer Responsibilities (6) → obligations, steps → complete
   │    ├─ Work Agreements (12) → meaning, example, watch-outs → complete
   │    ├─ Real-life Scenarios (12) → choose → instant feedback / Try again
   │    │                                → Next scenario
   │    ├─ Quiz (20) → Start → answer → instant feedback + explanation → Next
   │    │              → result ring, score, accuracy, answer review
   │    │              → Try again / Back to Learn / Progress
   │    └─ Progress → percentage, milestone bars, 12 badges, quiz history
   │
   ├─ SAVED
   │    Live snapshot (percentage, badges, saved count) → filter All / Terms /
   │    Rights & Duties / Clauses → open item → remove bookmark
   │
   └─ PROFILE
        Edit name/email/phone → choose Light/Dark/System theme → reminder
        toggles → Progress/Saved/Glossary links → Log out (confirm)
            → Login → sign back in; local learning data remains
```

---

## 3. Implemented Features

### 3.1 Splash and onboarding

- Animated navy/gold splash with a custom-painted scales-of-justice emblem,
  gold wordmark, tagline `Understand Your Work, Know Your Rights`, tagline
  rule, progress bar, privacy badge, and version line.
- Automatic navigation after 2.8 seconds to onboarding (first launch), Home
  (signed in), or Login (signed out).
- Three onboarding pages: understand work terms, know your rights, and know
  workplace responsibilities. Each has a bespoke illustration, chips, page
  dots, Skip, and Next / Get Started.

### 3.2 Login and registration

- **Registration** collects name, email, password, and confirm password.
  Validation requires a name of at least two characters, a valid email, a
  password of at least eight characters containing a letter and a number, and
  a matching confirmation. Duplicate emails are rejected.
- A live password-strength meter shows Weak, Fair, Good, or Strong.
- **Login** validates email and password, offers a password visibility toggle,
  and returns `Incorrect email or password.` for either an unknown account or
  a wrong password.
- Passwords are stored as SHA-256 of `salt::password`, using a random 16-byte
  salt per account. Plain passwords are never stored.
- Phone layout uses a card; desktop uses a split-screen with a navy editorial
  brand panel and the form on a white surface.

### 3.3 Home dashboard

- Time-aware greeting (Good morning / afternoon / evening), first name, and
  initials avatar that opens Profile.
- Search launch bar, deterministic **Term of the Day** card, and **Learning
  journey** card with live progress ring, completed milestone count, and bar.
- Horizontal **Explore categories** cards for the five glossary categories.
- **Recently viewed** terms from persisted history.
- Bottom navigation on phones with five tabs; a 104 px side rail at 960 px and
  above, expanding to 256 px from 1240 px.

### 3.4 Glossary — 131 employment terms

| Category | Terms |
| --- | --- |
| Employment Contracts | 22 |
| Salary & Benefits | 30 |
| Employee Rights | 26 |
| Workplace Policies | 28 |
| Termination | 25 |
| **Total** | **131** |

- Required terms such as Salary, Probation Period, Overtime, Notice Period,
  Termination, and Employment Contract are included.
- Every term page provides: category, short definition, definition, simple
  explanation, practical example, why it matters, Indian context, related-term
  links, tags, difficulty, and a bookmark toggle.
- Opening a term stores it in recently viewed history.

### 3.5 Real-time search

- Searches term names, short definitions, definitions, simple explanations,
  and category names.
- Every query token must match somewhere; multi-word queries work across
  fields; simple plurals match singular content.
- Results are ranked by exact name, prefix, substring, then field matches.
- Live suggestions prioritise term-name matches.
- Recent searches persist newest-first, case-insensitively de-duplicated, up to
  eight entries.
- The interface highlights matches, offers a clear button, shows a no-results
  state (`No matching terms found`), and lists recent searches when the field
  is cleared.

### 3.6 Bookmarks / Saved

- Bookmark toggles appear on glossary term details, Employee Rights details,
  Employer Responsibility details, agreement clause details, and the daily
  term card.
- Entries are stored as insertion-ordered `term:id`, `right:id`, or
  `clause:id` strings in `wt_bookmarks_v1`.
- The Saved tab supports filtering (All, Terms, Rights & Duties, Clauses),
  counts, helpful empty states, reopening, and one-tap removal.
- A live snapshot at the top shows the persisted progress percentage,
  completed milestones, unlocked badges, and saved-item count.

### 3.7 Employee Rights (India) — 6 topics

Wages & Salary Rights, Working Hours & Rest, Leave & Holidays, Safety & Health
at Work, Equality & Dignity at Work, and Social Security & Benefits. Each topic
has a tagline, overview, key points, law references, a practical example, and
related glossary terms.

### 3.8 Employer Responsibilities — 6 topics

Fair Treatment & Non-Discrimination, Timely Payment of Wages, Workplace Safety
& Health, Employee Benefits & Social Security, Preventing Harassment &
Ensuring Dignity, and Records, Grievances & Fair Exit. Each includes
obligations, practical steps, common mistakes, employee takeaways, laws, an
example, and related terms.

### 3.9 Work agreement learning — 12 clauses

Twelve clause lessons explain plain meaning, examples, key points, watch-outs,
and fair/standard wording, with related glossary terms.

### 3.10 Real-life scenarios — 12 situations

Interactive workplace dilemmas with multiple choices. A correct choice gives
feedback and marks the scenario complete. A wrong choice explains why and
offers Try again. Correct answers unlock Next scenario.

### 3.11 Quiz — 20 questions

- 20 multiple-choice questions, four options each, spanning Salary, Notice
  Period, Probation, Provident Fund, Overtime, POSH, Gratuity, Leave,
  Termination, Contracts, Wages, Social Security, Policies, Discipline, and
  Safety.
- Selecting an answer immediately shows correctness, the correct answer when
  wrong, and an explanation. Answers lock after selection.
- Progress bar and percentage-left indicator; leaving an in-progress quiz asks
  for confirmation.
- Result screen: percentage ring, score, tier title/message, Correct /
  Incorrect / Accuracy tiles, and review of all 20 questions with the user's
  answer, correct answer, and explanation.
- Each attempt is saved newest-first, capped at 30.

### 3.12 Progress and achievements

- **37 learning milestones**: 6 rights + 6 employer duties + 12 clauses +
  12 scenarios + 1 quiz.
- Progress percentage appears on the Home card, Saved snapshot, Progress
  screen, and Profile.
- **12 achievements**: First Steps, Word Explorer, Glossary Guru, Well Saved,
  Knowledge Curator, Rights Champion, Duty Bound, Clause Conscious, Scenario
  Solver, Quiz Starter, Sharp Mind, and Legal Eagle.
- The Progress screen shows the completion ring, per-module milestone bars,
  viewed-term count, quiz average, best score, badge count, achievement grid,
  and attempt history.

### 3.13 Profile and settings

- Identity card with initials, name, email, phone, and member-since date.
- Editable profile with validation and duplicate-email protection; saved
  changes persist.
- Quick links to Progress, Saved, and Glossary.
- Theme selector: Light / Dark / System, persisted and applied app-wide.
- Three persisted reminder toggles: quiz reminders, new-terms notifications,
  and weekly summary. These are stored preferences; no push-notification
  plugin is included.
- Logout with confirmation; clears only the session and keeps all local
  learning data.

### 3.14 Web APK download

On the web build, a **Download Android APK** card is shown on onboarding,
login, register, the Home dashboard, and Profile. It requests
`downloads/WORKTERMS-v1.0.0-release.apk`, which the local Node server serves
with the Android package MIME type and an attachment filename.

---

## 4. Technical Architecture & Complete Application Flow

### 4.1 Technology stack

| Layer | Implementation |
| --- | --- |
| UI framework | Flutter 3.47.8 / Dart 3.13.7 |
| State management | `provider` with `ChangeNotifier` services |
| Navigation | Named routes through `AppRouter.onGenerateRoute` with fade + slide transitions |
| Persistence | `shared_preferences` (strings, string lists, booleans, JSON) |
| Cryptography | `crypto` package, random salt from `Random.secure()` |
| Localization/formatting | `intl` for dates, custom greeting and strength formatters |
| Web download | `web` package for a browser anchor download |
| Backend | **None remote** — the data layer is an on-device service layer plus a zero-dependency local static server for the web build |

### 4.2 Source layout

```text
lib/
  main.dart                     Entry point, bindings, SharedPreferences, runApp
  app.dart                      MultiProvider, MaterialApp, themes, initial route
  core/
    routing/                    AppRoutes, AppRouter.onGenerateRoute
    theme/                      Navy/white/gold palettes, light + dark ThemeData
    utils/                      Validators, formatters, APK info and download
    widgets/                    Logo, buttons, cards, bookmark toggle, search widgets,
                                progress ring, APK download card
  models/                       GlossaryTerm, learning models, UserAccount
  data/
    glossary/*.dart             131 terms in 5 category files
    glossary_data.dart          Lookup, category filter, daily term, search, suggestions
    rights_data.dart            6 Employee Rights topics
    employer_data.dart          6 Employer Responsibilities topics
    agreement_data.dart         12 agreement clauses
    scenario_data.dart          12 workplace scenarios
    quiz_data.dart              20 quiz questions
    onboarding_data.dart        3 onboarding pages
  services/
    auth_service.dart           Salted SHA-256 auth, session, profile updates
    bookmark_service.dart       Saved terms/rights/clauses
    progress_service.dart       Viewed terms, completions, quiz attempts, achievements
    search_history_service.dart Recent searches (max 8)
    settings_service.dart       Theme, reminder booleans, onboarding flag
  screens/
    splash/ onboarding/ auth/ home/ shell/
    glossary/ learn/ rights/ employer/ agreements/ scenarios/
    quiz/ bookmarks/ progress/ profile/
android/                        Android project, launcher icons, release signing setup
web/                            Web shell, manifest, icons, downloadable APK copy
tools/serve_web.js              Local static server for build/web
test/                           data_test.dart, services_test.dart, app_flow_test.dart
docs/APPLICATION_OVERVIEW.md    Extended verified technical reference
releases/                       Signed APK, checksum, icon preview
```

### 4.3 Application startup flow

```text
main()
  WidgetsFlutterBinding.ensureInitialized()
  SystemChrome.setPreferredOrientations(...)
  SharedPreferences.getInstance()
  runApp(WorkTermsApp(prefs: prefs))

WorkTermsApp.initState()
  AuthService(prefs)
  BookmarkService(prefs)
  ProgressService(prefs, bookmarkService)  // listens to bookmark changes
  SearchHistoryService(prefs)
  SettingsService(prefs)

WorkTermsApp.build()
  MultiProvider(values: the five services)
    Consumer<SettingsService>
      MaterialApp(
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: settings.themeMode,
        home: SplashScreen(),
        onGenerateRoute: AppRouter.onGenerateRoute,
      )

SplashScreen (2.8 s hold, one-shot 2.4 s animation)
  if !settings.onboardingCompleted  → pushNamedAndRemoveUntil('/onboarding')
  else if auth.isAuthenticated      → pushNamedAndRemoveUntil('/home')
  else                              → pushNamedAndRemoveUntil('/login')

Onboarding completion
  settings.completeOnboarding()  → persists wt_onboarding_completed_v1
  auth.isAuthenticated ? '/home' : '/login'

MainShell
  IndexedStack of 5 tabs; selection switches Home, Glossary, Learn, Saved,
  Profile. Widgets react to provider notifications.
```

### 4.4 Authentication and account flow

```text
REGISTER
RegisterScreen form + Validators
  → AuthService.register(name, email, password)
      trim name; lowercase email
      validate name/email/password; reject duplicate email
      salt = base64Url(Random.secure(), 16 bytes)
      passwordHash = sha256(utf8('$salt::$password'))
      _accounts[email] = UserAccount(...)
      persist wt_accounts_v1 (JSON map)
      persist wt_session_email_v1 = email
      notifyListeners()
  → navigate to Home shell

LOGIN
LoginScreen form + Validators
  → AuthService.login(email, password)
      lowercase email; find account
      recompute sha256(salt::password); compare
      mismatch → 'Incorrect email or password.'
      match → set session email, notifyListeners()
  → navigate to Home shell

PROFILE EDIT
EditProfileScreen
  → AuthService.updateProfile(name, email, phone)
      validate name/email/optional phone
      if email changed and already used → error
      re-key account map if email changed; update session email
      persist accounts; notifyListeners()

LOGOUT
ProfileScreen confirmation dialog
  → AuthService.logout() removes only wt_session_email_v1
  → returns to Login; accounts, bookmarks, progress and settings remain
```

### 4.5 State management and local "backend" services

There is no remote API, database server, cloud function, or third-party
backend. The backend role is fulfilled by five `ChangeNotifier` services in
`lib/services/`, backed by `SharedPreferences`:

| Service | Responsibility | Storage key(s) |
| --- | --- | --- |
| `AuthService` | Accounts, salted password hashes, active session, profile edits | `wt_accounts_v1`, `wt_session_email_v1` |
| `BookmarkService` | Ordered saved entries across terms, rights/duties, clauses | `wt_bookmarks_v1` |
| `ProgressService` | Viewed terms, module completions, quiz attempts, achievements, computed percentage | `wt_viewed_terms_v1`, `wt_completed_rights_v1`, `wt_completed_employers_v1`, `wt_completed_clauses_v1`, `wt_completed_scenarios_v1`, `wt_quiz_attempts_v1` |
| `SearchHistoryService` | Recent glossary queries, newest-first, max 8 | `wt_search_history_v1` |
| `SettingsService` | Onboarding flag, theme mode, three reminder preferences | `wt_onboarding_completed_v1`, `wt_settings_theme_v1`, `wt_settings_notify_quiz_v1`, `wt_settings_notify_terms_v1`, `wt_settings_notify_weekly_v1` |

Provider widgets (`context.watch`) rebuild affected screens when services call
`notifyListeners()`. `ProgressService` also listens to `BookmarkService`, so
badge counts and saved-item totals refresh immediately after a bookmark
changes. Commands (`context.read`) call service methods without subscribing.

### 4.6 Navigation flow

`AppRouter.onGenerateRoute` maps route names to screens with a 340 ms fade +
slide transition. Routes include `/`, `/onboarding`, `/login`, `/register`,
`/home`, `/search`, `/category`, `/term`, `/rights`, `/rights-detail`,
`/employer`, `/employer-detail`, `/agreements`, `/agreement-detail`,
`/scenarios`, `/scenario-detail`, `/quiz`, `/quiz-result`, `/progress`, and
`/edit-profile`. Object arguments (term, topic, clause, scenario, quiz result)
are passed through `RouteSettings.arguments`.

### 4.7 Feature data flows

**Glossary search**

```text
SearchScreen.onChanged(query)
  → GlossaryData.search(query)
       lowercase + tokenise
       every token must match name, short definition, category, definition,
       or simple explanation
       score: exact name 220 / prefix 150 / substring 110; token hits weighted
       sort by score, then alphabetically
  → GlossaryData.suggestions(query) fills suggestion chips (name matches first)
  → SearchScreen renders highlighted matches or "No matching terms found"
  → opening a term: ProgressService.markTermViewed(term.id)
  → SearchHistoryService.add(query) persists recent searches
```

**Glossary term and bookmarks**

```text
TermDetailScreen(term)
  → ProgressService.markTermViewed(term.id)   // inserts at end, capped at 120
  → BookmarkButton(type: term, id: term.id)
      → BookmarkService.toggle(type, id)
          add/remove "term:<id>" in _entries
          persist wt_bookmarks_v1
          notifyListeners()
      → SnackBar confirmation
      → BookmarkService notifies ProgressService, refreshing achievements
  → Saved tab (BookmarksScreen)
      watch BookmarkService + ProgressService
      resolve IDs against GlossaryData / rightsTopics /
      employerResponsibilities / agreementClauses
      filter, display snapshot, open item, or remove inline
```

**Learning module completion**
Each detail screen calls its matching `ProgressService.mark*Completed(id)`
only for a valid ID. Completion sets prevent duplicates, persist the ID list,
and update the percentage and badges. Step completion screens can also be
bookmarked: rights and employer duty details use `BookmarkType.right`, and
agreement clauses use `BookmarkType.clause`.

**Scenario flow**

```text
ScenarioDetailScreen
  choose option
    ├─ wrong → explanation + Try again; scenario is not marked complete
    └─ correct → explanation + Next scenario + markScenarioCompleted(id)
  Next loads the next scenario in the list
```

**Quiz flow**

```text
QuizScreen
  Start → _started = true, index 0
  _choose(option): ignored if already answered; locks answer
      feedback card: Correct! / Not quite + correct answer + explanation
  _next():
      if not last → index++
      if last → _submitting = true
          score = count(_answers[i] == correctIndex)
          ProgressService.recordQuizAttempt(score, total: 20)
              insert newest-first, cap 30, persist wt_quiz_attempts_v1
          pushReplacementNamed('/quiz-result', QuizResult(score, total,
          answers, completedAt))
  QuizResultScreen
      tier: >=90 Legal Eagle, >=75 Workplace Champion, >=60 Sharp Mind,
            >=40 Getting There, else Keep Learning
      ring percentage, Correct / Incorrect / Accuracy, actions, 20-item review
```

**Home dashboard**

```text
HomeScreen
  watch AuthService → first name, initials
  watch ProgressService → percentage, milestone counts, recent viewed terms
  GlossaryData.dailyTerm() → deterministic daily term
  cards → named routes or MainShell tab switch via onNavigateTab
```

### 4.8 Responsive UI flow

- **Phones:** single-column layouts, custom bottom navigation bar, scrollable
  onboarding and forms, bottom-sheet-free navigation, rounded cards.
- **Wide screens (≥960 px):** 104 px side navigation rail; **≥1240 px:**
  expanded 256 px rail with labels, brand lockup, and privacy note.
- **Auth ≥1040 × 640:** split-screen navy showcase + form panel.
- **Onboarding ≥820 × 520:** editorial two-column panel.
- Light and dark themes are built from a custom `AppPalette` theme extension.

### 4.9 Web hosting and APK download flow

```text
flutter build web --release
  copies web/ (including downloads/WORKTERMS-v1.0.0-release.apk) into build/web
  compiles Dart to build/web/main.dart.js

node tools/serve_web.js [port]
  serves build/web on http://localhost:8080 (or custom port)
  SPA fallback to index.html for non-asset routes
  .apk → Content-Type: application/vnd.android.package-archive,
         Content-Disposition: attachment; filename="WORKTERMS-v1.0.0-release.apk"

Web user taps "Download Android APK"
  → apk_download_web.dart creates a hidden anchor to
    downloads/WORKTERMS-v1.0.0-release.apk and clicks it
  → browser downloads the signed release APK
  → SnackBar: "Downloading WORKTERMS-v1.0.0-release.apk — check your browser downloads."
```

On non-web platforms `canDownloadApk` is false and the button renders nothing.
The server is only a static host/APK download endpoint; it does not store user
accounts, progress, or bookmarks.

### 4.10 Security and privacy model

- No remote backend, analytics, ads, or telemetry.
- Accounts and learning data stay in browser/device `SharedPreferences`.
- Password hashes use SHA-256 with a unique 16-byte random salt per account.
- Session is just the signed-in email key in local storage; clearing app data
  removes it, and logout removes only the session.
- Android release APK is signed with the project release key (see below).
- `android/key.properties` and the `.jks` keystore are excluded by `.gitignore`
  and must never be published.

---

## 5. Setup, Testing, Release & Verification

### Prerequisites

- Flutter 3.47.x with bundled Dart 3.13.x (located at `C:\src\flutter` in this
  environment)
- Android SDK with platform/build-tools 36 and JDK 17
- Chrome or Edge for the web build
- Node.js only for the optional local web server

### Run in VS Code

Open the `WORKTERMS` folder and use `.vscode/launch.json`:

- **WORKTERMS (debug / profile / release)** — Android device or emulator
- **WORKTERMS (Chrome)** — web in Chrome
- **WORKTERMS (Edge)** — web in Edge

### Commands

```powershell
# Dependencies
flutter pub get

# Static analysis
flutter analyze

# Full test suite (39 tests)
flutter test --reporter compact

# Run on a connected Android device/emulator
flutter run

# Run web in Chrome
flutter run -d chrome --web-port 8090

# Static web release build
flutter build web --release

# Serve build/web locally at http://localhost:8080 (enables APK download)
node tools/serve_web.js

# Signed Android release APK
flutter build apk --release
```

### Release signing

- `android/app/build.gradle.kts` reads `android/key.properties` relative to
  `android/` and applies signing config `release` to `buildTypes.release`.
- If `key.properties` is absent, the build falls back to debug signing.
- Release configuration leaves `isMinifyEnabled` and `isShrinkResources` false.
- Signing files: `android/key.properties`, `android/app/upload-keystore.jks`
  (alias `upload`; do not expose their contents).

### Current release artifact (rebuilt 24 December 2026)

| Item | Value |
| --- | --- |
| Gradle output | `build\app\outputs\flutter-apk\app-release.apk` |
| Delivery copy | `releases\WORKTERMS-v1.0.0-release.apk` |
| Web download copy | `web\downloads\WORKTERMS-v1.0.0-release.apk` (and `build\web\downloads\...` after web build) |
| Size | **56,876,166 bytes** (about **54.2 MB**) |
| SHA-256 | `59a37c4564efea1efe761ff1cf99f6e14c720623b86d0fae92c075d0185fa6f0` |
| Checksum file | `releases\WORKTERMS-v1.0.0-release.apk.sha256` |
| Signature | APK Signature Scheme **v2 verified** (`apksigner`) |
| Signer | `CN=WORKTERMS, OU=Mobile, O=WORKTERMS, L=New Delhi, ST=Delhi, C=IN`; RSA 2048-bit |
| Package / version | `com.workterms.workterms` · versionCode `1` · versionName `1.0.0` |
| SDK / label | minSdk `24`, targetSdk `36`, label `WORKTERMS` |

`build\app\outputs\flutter-apk\app-release.apk`,
`releases\WORKTERMS-v1.0.0-release.apk`,
`web\downloads\WORKTERMS-v1.0.0-release.apk`, and
`build\web\downloads\WORKTERMS-v1.0.0-release.apk` had the same SHA-256 at
verification time.

> **Important:** if you build a new APK, copy
> `build\app\outputs\flutter-apk\app-release.apk` over
> `releases\WORKTERMS-v1.0.0-release.apk` and
> `web\downloads\WORKTERMS-v1.0.0-release.apk`, regenerate the `.sha256` file,
> update the displayed size in `lib/core/utils/apk_info.dart` if it changed,
> and run `flutter build web --release` again so the web download stays in
> sync.

### Verified test and build results

| Check | Result |
| --- | --- |
| `flutter pub get` | Completed successfully |
| `flutter analyze` | **No issues found** |
| `flutter test --reporter compact` | **39 tests passed** |
| `flutter build apk --release` | Succeeded — `build\app\outputs\flutter-apk\app-release.apk` (54.2 MB) |
| `apksigner verify --verbose --print-certs` | Verified; v2 scheme true; 1 signer |
| `aapt2 dump badging` | Package, version, min/target SDK, label, activity, and merged permission confirmed |
| `flutter build web --release` | Completed (`build\web`) |
| Web APK endpoint | HTTP 200, length 56,876,166, Android package MIME type, attachment filename |
| Browser renders inspected | Splash, onboarding, login, and home at phone/desktop viewports |

**Test suite breakdown**

- `test/data_test.dart` — content integrity and data behavior: 131 terms across
  five populated categories, unique IDs, complete term fields, related-term
  validity, deterministic term of the day, search ranking/tokens/plurals,
  suggestions, six rights, six employer duties, twelve clauses, twelve
  scenarios with one correct option each, and twenty valid quiz questions.
- `test/services_test.dart` — auth validation/hashing/register/login/profile/
  logout, bookmark toggle/count/persistence for all three bookmark types,
  progress milestones/percentage/achievements, immediate progress notification
  on bookmark changes, 30-attempt quiz history, average/best score, search
  history limits/dedupe, settings and theme persistence.
- `test/app_flow_test.dart` — two full widget flows on a 430 × 932 viewport:
  1. Splash → onboarding → register validation → account creation → home →
     search `salary` → term detail → bookmark → no-results state → clear and
     recent history → Saved filters/removal → profile logout dialog → failed
     login → successful login with data retained.
  2. Signed-in splash → Learn → scenario (wrong, retry, correct, next) →
     20-question quiz (15/20 = 75%, feedback, result summary) → Progress hub →
     edit profile → theme switching → reminder toggles → progress link →
     logout → login with retained updated name.

### Verification limits

- No physical Android device or emulator image was available in this
  environment (`flutter devices` showed only Windows, Chrome, and Edge). The
  release APK was therefore verified through the Gradle release build, APK
  signature verification, manifest badging, and Flutter tests — not installed
  and launched on Android hardware.
- The Windows desktop C++ workload for Visual Studio is not installed; the
  project contains only Android and web platform folders.

### Manual release verification commands

```powershell
& "C:\Android\Sdk\build-tools\36.0.0\apksigner.bat" verify --verbose --print-certs "releases\WORKTERMS-v1.0.0-release.apk"
& "C:\Android\Sdk\build-tools\36.0.0\aapt2.exe" dump badging "releases\WORKTERMS-v1.0.0-release.apk"
Get-FileHash "releases\WORKTERMS-v1.0.0-release.apk" -Algorithm SHA256
Get-Content "releases\WORKTERMS-v1.0.0-release.apk.sha256"
```

---

## Disclaimer

WORKTERMS is an **educational guide, not legal advice**. Employee-rights,
employer-duty, agreement, scenario, and quiz content is written for Indian
workplaces in simplified language and reflects general principles. Laws,
thresholds, and rules change; verify current statutes or consult a qualified
professional for a specific situation.

© WORKTERMS · Understand Your Work, Know Your Rights.
