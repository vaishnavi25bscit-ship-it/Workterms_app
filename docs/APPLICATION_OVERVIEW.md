# WORKTERMS — Application Overview & Verified Technical Reference

> Verified from the project files and build outputs on 24 December 2026.
> This document describes the existing application; it does not change any
> build configuration.

## 1. Application identity

| Item | Verified value | Source |
| --- | --- | --- |
| Application / brand name | **WORKTERMS** | Android label, web manifest, `web/index.html`, `README.md` |
| Tagline | **Understand Your Work, Know Your Rights** | `lib/screens/splash/splash_screen.dart`, `README.md`, web metadata |
| Dart / Flutter package name | `workterms` | `pubspec.yaml` |
| Version | `1.0.0+1` (`versionName 1.0.0`, `versionCode 1`) | `pubspec.yaml`; confirmed in APK badging |
| Android application ID | **`com.workterms.workterms`** | `android/app/build.gradle.kts`; confirmed in APK badging |
| Android namespace | `com.workterms.workterms` | `android/app/build.gradle.kts` |
| Main Android activity | `com.workterms.workterms.MainActivity` | `AndroidManifest.xml`, `MainActivity.kt`; confirmed in APK badging |
| Web app name | WORKTERMS | `web/manifest.json` |

## 2. Platform and toolchain details

| Item | Verified value |
| --- | --- |
| Flutter / Dart | Flutter 3.47.8 stable · Dart 3.13.7 |
| Present platform projects | `android/` and `web/` (no `ios/`, `windows/`, `macos/`, or `linux/` project folders) |
| Android min SDK | 24 (confirmed in APK badging) |
| Android target / compile SDK | 36 / 36 |
| Java / Kotlin target | Java 17 / JVM 17 |
| Android Gradle Plugin | 9.1.0 |
| Gradle wrapper | 9.3.1 |
| Kotlin plugin | 2.4.0 |
| Web build | `build/web/` |
| Android build tools used for verification | `C:\Android\Sdk\build-tools\36.0.0` |

### Android permissions

The merged release APK declares only:

- `com.workterms.workterms.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`
  (auto-generated internal broadcast permission)

No `INTERNET`, location, storage, camera, or contacts permission is requested in
the merged APK. The app is local-first and works offline.

## 2.4 Target users

WORKTERMS is written for people who need to understand Indian workplace rules
and employment documents in everyday language.

| User group | Why they are a target user | What in the app serves them |
| --- | --- | --- |
| **Employees** | Working people need to understand pay, hours, leave, safety, benefits, dignity at work, and what happens at exit. | Employee Rights (6 topics), Employer Responsibilities (6 topics), 131-term glossary, salary/PF/ESI/gratuity/leave terms, agreement clauses, scenarios, bookmarking and progress tracking. |
| **Job seekers** | Candidates must evaluate offer letters and contracts before signing and compare pay structures and conditions. | Offer letter, appointment letter, CTC, salary structure, probation, notice period, non-compete, confidentiality, IP, bond, and other contract terms; 12 agreement-clause lessons; bookmarking for later reference. |
| **Graduates and first-time job seekers** | New entrants to the workforce often have no background in employment law or contract language. | Three illustrated onboarding pages, plain-language definitions and examples, real-life workplace scenarios, the 20-question quiz with instant explanations, achievements, and a guided Home → Learn → Progress path. |

Secondary audiences supported by the content include interns, early-career
professionals changing jobs, and anyone preparing for an HR or workplace
discussion. The Employer Responsibilities module also makes the app useful to
team leads, supervisors, and small-business employers who want a plain-language
view of expected workplace obligations.

## 3. Purpose and objectives

WORKTERMS is a LegalTech learning application that explains employment terms,
employee rights, employer responsibilities, work-agreement clauses, and
workplace situations in plain language. Its content is oriented to Indian
workplaces (`README.md`, `lib/data/`).

Objectives reflected in the implemented screens and data:

1. **Make employment language understandable** — short definitions, detailed
   definitions, simple explanations, practical examples, importance notes,
   Indian context, and related terms for every glossary entry.
2. **Build rights awareness** — six Employee Rights topics covering wages,
   working hours and rest, leave and holidays, safety and health, equality and
   dignity, and social security.
3. **Clarify employer duties** — six Employer Responsibilities topics covering
   fair treatment, timely wages, workplace safety, employee benefits, dignity
   and anti-harassment, and records/grievances.
4. **Prepare people before signing** — twelve agreement-clause lessons with
   plain meaning, examples, key points, watch-outs, and related terms.
5. **Practise judgement** — twelve interactive real-life workplace scenarios
   with multiple choices and explained feedback.
6. **Check understanding** — a 20-question multiple-choice quiz with instant
   feedback, scoring, a performance summary, and full answer review.
7. **Let learners keep what matters** — bookmarking for glossary terms,
   employee rights/employer duties, and agreement clauses, plus locally
   persisted progress and achievements.
8. **Keep personal data local** — accounts, sessions, bookmarks, search history,
   quiz attempts, and settings are stored on the device with
   `shared_preferences`; there is no analytics or backend service.

## 4. Problems the app addresses

- Employment contracts and HR policies often use terminology that is hard to
  interpret without legal training.
- Employees and job-seekers may not know which rights apply to wages, hours,
  leave, safety, dignity, and social security.
- Important clauses such as notice period, non-compete, confidentiality, and
  deductions are easy to accept without understanding the practical effect.
- Knowing a definition is not the same as knowing what to do in a real
  workplace situation; scenarios and explained quiz answers bridge that gap.
- Learners need a way to revisit saved terms, rights, and clauses, and to see
  their progress without creating an online account.

## 5. Major benefits

- Plain-language, example-led explanations instead of bare legal definitions.
- One place for glossary, rights, employer duties, agreement clauses,
  scenarios, quiz, saved items, and progress.
- Real-time ranked search with suggestions and persistent recent searches.
- Offline/local-first storage; account passwords are salted and SHA-256 hashed.
- Works on Android and as a responsive web app (Chrome/Edge from VS Code).
- Signed Android release APK with v2 signature; web build includes a direct
  Android APK download button.
- Premium navy, white, and gold design with bundled Poppins typography and
  responsive layouts (bottom navigation on phones, rail on wide screens).

### 5.1 How each target group benefits

**Employees**

- Look up an unfamiliar payslip item, deduction, leave rule, or exit term in
  the glossary and see a practical example plus why it matters.
- Read the six Employee Rights topics to understand protections around wages,
  working hours and rest, leave, safety, equality and dignity, and social
  security.
- Check the six Employer Responsibilities topics to know what an employer is
  expected to do about fair treatment, timely wages, safety, benefits,
  harassment, and grievances.
- Save important terms, rights, or clauses and revisit them from the Saved tab
  with one tap.
- See a live progress percentage, milestones, badges, and quiz history on the
  Progress screen and Home/Saved cards.

**Job seekers**

- Study the 12 agreement clauses before signing an offer: offer letter,
  probation, notice period, non-compete, confidentiality, IP assignment,
  deductions, termination, and related clauses.
- Use glossary entries for CTC, gross salary, basic salary, take-home pay,
  provident fund, gratuity, bond, and fixed-term contracts to compare offers
  more confidently.
- Bookmark clauses and terms they want to revisit before a negotiation or
  joining date.
- Practise judgement with scenarios and the quiz, then review every answer and
  explanation at the end.

**Graduates and first-time job seekers**

- Start with three short onboarding pages that explain what the app covers.
- Learn from definitions written without legal jargon, with examples such as
  offer letters, payslips, probation, leave, and workplace situations.
- Build confidence through interactive scenarios and a 20-question quiz where
  every choice gets an immediate explanation.
- Stay motivated through achievements and visible progress while all data stays
  on the device.

### 5.2 Main user journey

```text
First launch
  Splash (animated, auto-navigates)
      → Onboarding (3 pages, Skip or Get Started)
          → Register (new user) or Log in (existing account)
              → Home dashboard

Returning launch
  Splash → Home if signed in, otherwise Login
  Onboarding is skipped once wt_onboarding_completed_v1 is true

Home dashboard (core hub)
  ├─ Search bar → Search screen
  │    type query → live suggestions/results → open term → bookmark
  │    recent searches saved; clear query shows history; no match shows
  │    "No matching terms found"
  ├─ Term of the Day → term detail → bookmark / revisit
  ├─ Learning journey card → Progress & Achievements
  ├─ Explore categories → Category screen → term detail
  └─ Recently viewed → reopen a term

Bottom navigation (phone) / side rail (wide screens)
  ├─ Glossary → categories → terms → detail → bookmark → mark viewed
  ├─ Learn
  │    ├─ Employee Rights → topic → key points, laws, example → complete
  │    ├─ Employer Responsibilities → topic → obligations, steps → complete
  │    ├─ Work Agreements → clause → meaning, example, watch-outs → complete
  │    ├─ Real-life Scenarios → choose option → feedback / Try again → Next
  │    ├─ Quiz → Start → 20 questions → instant feedback each → result summary
  │    │         → Correct / Incorrect / Accuracy → answer review
  │    │         → Try again, Back to Learn, or Progress
  │    └─ Progress → percentage ring, milestones, badges, quiz history
  ├─ Saved → All / Terms / Rights & Duties / Clauses
  │         → view live snapshot → reopen saved item → remove bookmark
  └─ Profile → edit name/email/phone → theme → notification toggles
              → Progress / Saved / Glossary links → Log out (confirm)
                   → Login screen → sign back in (local data retained)
```

All steps above are backed by widget tests or service tests in the project.

## 6. Implemented features

### 6.1 Splash and onboarding

- Animated navy/gold splash with a custom-drawn scales-of-justice emblem,
  WORKTERMS wordmark, exact tagline
  `Understand Your Work, Know Your Rights`, progress bar, and privacy badge.
- Auto-navigation after 2.8 seconds (`SplashScreen.holdDuration`):
  onboarding on first launch → home when signed in → login otherwise.
- Three onboarding pages with illustrations, category chips, page dots, Skip,
  Next, and Get Started. Completing onboarding sets
  `wt_onboarding_completed_v1`.

### 6.2 Login and registration

- **Registration:** full name, email, password, and confirm password with
  validation. Name is at least two characters; email must look valid; password
  must be at least 8 characters with at least one letter and one number;
  confirmation must match. Duplicate emails are rejected. A live password
  strength meter shows Weak / Fair / Good / Strong.
- **Login:** email and password validation with a visibility toggle on the
  password field. Unknown emails and wrong passwords return the same
  `Incorrect email or password.` message.
- **Security:** each account receives a random 16-byte salt; the stored value is
  SHA-256 of `salt::password`. Plain-text passwords are never stored.
- **Persistence:** accounts are stored in `wt_accounts_v1` and the active
  session in `wt_session_email_v1`. Logout clears only the session, so learning
  data survives logout.
- **Layout:** phone card layout and a split-screen desktop layout with a navy
  brand panel. Keys such as `login_email`, `login_password`,
  `login_submit`, `register_name`, `register_email`, `register_password`,
  `register_confirm`, and their visibility toggles are used by the widget tests.

### 6.3 Home dashboard

- Time-aware greeting (morning/afternoon/evening), first name, initials avatar
  that opens the Profile tab, and search launch bar.
- **Term of the Day** card using a deterministic daily rotation through the
  glossary; opens the term detail and can be bookmarked directly.
- **Learning journey** card with live percentage ring, completed milestones,
  and progress bar; opens the Progress & Achievements screen.
- **Explore categories** horizontal cards for the five glossary categories.
- **Recently viewed** terms from persisted viewing history.
- Five-tab shell: Home, Glossary, Learn, Saved, Profile. On phones it uses a
  custom bottom navigation bar; at widths of 960 px and above it uses a side
  rail (expanded to 256 px from 1240 px).

### 6.4 Glossary and term details

- **131 glossary terms** in five categories:
  Employment Contracts (22), Salary & Benefits (30), Employee Rights (26),
  Workplace Policies (28), and Termination (25).
- Required terms including **Salary**, **Probation Period**, **Overtime**,
  **Notice Period**, **Termination**, and **Employment Contract** are present.
- Every term page includes: category, short definition, full definition,
  simple explanation, practical example, why it matters, Indian context,
  related-term links, tags, difficulty, and bookmark toggle.
- Opening a term records it in recently viewed history.

### 6.5 Real-time glossary search

- Searches term names, short definitions, full definitions, simple
  explanations, and category names.
- Every query token must match; multi-word queries work across fields, and
  simple plural tokens (for example `salaries`) also match singular content.
- Results are ranked: exact name, prefix, name substring, then field matches.
- Live suggestions prioritise term-name matches; recent search history stores
  up to 8 queries (newest first, case-insensitive de-duplication) in
  `wt_search_history_v1`.
- Matches are highlighted; a clear button is available; a friendly
  `No matching terms found` empty state is shown for nonsense queries.

### 6.6 Bookmarks / Saved

- Bookmark toggles exist on glossary term details, Employee Rights details,
  Employer Responsibility details, Agreement Clause details, and the daily term.
- Saved entries are stored as insertion-ordered `type:id` strings in
  `wt_bookmarks_v1`, where `type` is `term`, `right`, or `clause`.
- The Saved tab lists terms, rights/employer duties, and clauses, with filter
  chips (All, Terms, Rights & Duties, Clauses), counts, helpful empty states,
  tap-to-revisit, and one-tap removal.
- A live learning snapshot on the Saved tab shows the persisted progress
  percentage, milestones completed, unlocked badges, and saved-item count.
- Bookmark toggles show confirmation SnackBars (`Saved to bookmarks` /
  `Removed from bookmarks`).

### 6.7 Employee Rights module

Six plain-language topics (`lib/data/rights_data.dart`):
`wages-rights`, `working-hours-rest`, `leave-holidays`, `safety-health`,
`equality-dignity`, and `social-security`. Each topic has a tagline, overview,
key points, law references, a practical example, and related glossary terms.
Opening a topic marks it complete in `wt_completed_rights_v1`.

### 6.8 Employer Responsibilities module

Six topics (`lib/data/employer_data.dart`): `fair-treatment`,
`timely-wages`, `safe-workplace`, `benefits-compliance`, `anti-harassment`, and
`records-grievances`. Each includes obligations, practical steps, common
mistakes, employee takeaways, laws, an example, and related terms. Completion
is stored in `wt_completed_employers_v1`.

### 6.9 Work agreement learning module

Twelve clause lessons (`lib/data/agreement_data.dart`) with plain meaning,
examples, key points, watch-outs, fair/standard wording, and related terms.
Completion is stored in `wt_completed_clauses_v1`.

### 6.10 Real-life scenarios

Twelve interactive scenarios (`lib/data/scenario_data.dart`) with multiple
choices. A correct answer shows feedback and marks the scenario complete
(`wt_completed_scenarios_v1`); a wrong answer explains why and offers
Try again. Correct answers unlock Next scenario.

### 6.11 Interactive quiz

- **20** multiple-choice questions (`lib/data/quiz_data.dart`), four options
  each, with topics such as Salary, Notice Period, Probation, Provident Fund,
  Overtime, POSH, Gratuity, Leave, Termination, Contracts, Wages, Social
  Security, Policies, and Safety.
- Selecting an option immediately reveals correctness, the correct answer when
  wrong, and an explanation. Answers lock after selection.
- Progress bar and percentage-left indicator; leaving an in-progress quiz asks
  for confirmation.
- Final result screen: percentage ring, score (`score / total`), tier title and
  message, Correct / Incorrect / Accuracy tiles, and full review of all 20
  questions with the user's answer, correct answer, and explanation.
- Every completed attempt is stored newest-first in `wt_quiz_attempts_v1`
  (maximum 30) and feeds progress and achievements.

### 6.12 Progress and achievements

- 37 learning milestones: 6 rights + 6 employer duties + 12 clauses +
  12 scenarios + 1 quiz.
- Progress percentage is calculated from completed milestones and shown on the
  home card, Saved snapshot, Progress screen, and Profile.
- Twelve achievements, including First Steps, Word Explorer, Glossary Guru,
  Well Saved, Knowledge Curator, Rights Champion, Duty Bound, Clause Conscious,
  Scenario Solver, Quiz Starter, Sharp Mind, and Legal Eagle.
- Progress screen includes the overall completion ring, per-module milestone
  bars, stats (terms viewed, quiz average, best score, badges), achievement
  grid, and quiz attempt history.

### 6.13 Profile and settings

- Identity card with initials, name, email, phone, and member-since date.
- Editable profile (`edit_profile_button`): name, email, optional phone with
  validation and duplicate-email protection; changes are persisted.
- Quick links to Progress, Saved, and Glossary.
- Theme selector: Light / Dark / System, persisted in `wt_settings_theme_v1`.
- Notification preferences persisted as booleans:
  `wt_settings_notify_quiz_v1`, `wt_settings_notify_terms_v1`, and
  `wt_settings_notify_weekly_v1`.
- Logout button with confirmation dialog (`Log out of WORKTERMS?`); confirming
  clears the session and returns to Login while keeping accounts and progress.
- On the web build, a "Download Android APK" button is shown on onboarding,
  login, register, the Home dashboard, and profile.

## 7. Local storage keys

| Key | Contents |
| --- | --- |
| `wt_accounts_v1` | JSON map of accounts keyed by lowercase email (name, email, phone, salt, password hash, createdAt) |
| `wt_session_email_v1` | Signed-in email, or absent when signed out |
| `wt_onboarding_completed_v1` | Whether onboarding has been completed |
| `wt_bookmarks_v1` | String list of `term:id`, `right:id`, `clause:id` |
| `wt_viewed_terms_v1` | Recently viewed glossary term IDs, capped at 120 |
| `wt_completed_rights_v1`, `wt_completed_employers_v1`, `wt_completed_clauses_v1`, `wt_completed_scenarios_v1` | Completed module IDs |
| `wt_quiz_attempts_v1` | JSON list of the latest 30 quiz attempts |
| `wt_search_history_v1` | Recent search queries, capped at 8 |
| `wt_settings_theme_v1` | `light`, `dark`, or `system` |
| `wt_settings_notify_quiz_v1`, `wt_settings_notify_terms_v1`, `wt_settings_notify_weekly_v1` | Reminder preference booleans |

## 8. Release artifact and verification

### Android release APK (rebuilt 24 December 2026)

| Item | Value |
| --- | --- |
| Build output | `build\app\outputs\flutter-apk\app-release.apk` |
| Delivery copy | `releases\WORKTERMS-v1.0.0-release.apk` |
| Web download copy | `web\downloads\WORKTERMS-v1.0.0-release.apk` (copied to `build\web\downloads\` by the web build) |
| Size | 56,876,166 bytes (about 54.2 MB) |
| SHA-256 | `59a37c4564efea1efe761ff1cf99f6e14c720623b86d0fae92c075d0185fa6f0` |
| Signing | Verified with `apksigner` using APK Signature Scheme v2; certificate `CN=WORKTERMS, OU=Mobile, O=WORKTERMS, L=New Delhi, ST=Delhi, C=IN`; RSA 2048-bit |
| Version | `versionCode 1`, `versionName 1.0.0` |
| Label | WORKTERMS |
| Checksum file | `releases\WORKTERMS-v1.0.0-release.apk.sha256` |

The build output, `releases/` copy, `web/downloads/` copy, and
`build/web/downloads/` copy had the same SHA-256 at verification time.

### Checks performed

- `flutter pub get` — completed successfully.
- `flutter analyze` — **No issues found**.
- `flutter test --reporter compact` — **39 tests passed**:
  - `test/data_test.dart`: content integrity, search ranking/tokens/suggestions,
    rights, employer duties, clauses, scenarios, and the 20-question quiz.
  - `test/services_test.dart`: auth hashing/registration/login/profile,
    bookmarks persistence, progress/completion/achievements/quiz history,
    search history, settings, and theme persistence.
  - `test/app_flow_test.dart`: two full widget flows covering splash,
    onboarding, registration/login validation, dashboard, search, term detail,
    bookmarks, saved tab, Learn, scenario, quiz, progress, profile edit,
    theme, notification toggles, and logout.
- `flutter build apk --release` — succeeded.
- `apksigner verify --verbose --print-certs` — verified (v2 scheme true).
- `aapt2 dump badging` — confirmed package ID, version, min/target SDK, label,
  launchable activity, and merged permission.
- `flutter build web --release` — completed and produced `build/web`.
- Responsive browser renders were inspected for the splash, onboarding, login,
  and mobile home screens at phone/desktop viewport sizes.

### Verification limits

- No Android emulator image or physical Android device was connected in this
  environment (`flutter devices` listed only Windows, Chrome, and Edge), so the
  APK was verified by build, signature, manifest inspection, and Flutter widget
  tests rather than on-device installation/launch.
- Visual Studio's Windows desktop C++ workload is not installed; Windows
  desktop builds are not part of this Flutter project's present platform
  folders and were not built.

## 9. Reproduce the verified builds

```powershell
flutter pub get
flutter analyze
flutter test --reporter compact
flutter build apk --release
flutter build web --release
```

After a new release build, copy `build\app\outputs\flutter-apk\app-release.apk`
to `releases\WORKTERMS-v1.0.0-release.apk` and
`web\downloads\WORKTERMS-v1.0.0-release.apk`, update the checksum file, and
rebuild the web app so `build/web/downloads/` stays in sync.
