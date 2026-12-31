# Development Log — Cashora

## Stage 1: Project Configuration, Material 3 Theme & Navigation Architecture
**Date:** 2026-12-31

### Changes Implemented
- Configured Flutter package metadata in `Source-Code/pubspec.yaml` (`name: cashora`, `description: "Cashora — ATM Safety Education Flutter Application"`, `sdk: ^3.14.3`, preserving `material_ui: ^1.14.0` and `shared_preferences: ^2.5.3`).
- Updated Android configuration:
  - `Source-Code/android/app/src/main/AndroidManifest.xml`: set `android:label="Cashora"`.
  - `Source-Code/android/app/build.gradle.kts`: set `namespace = "com.cashora.app"` and `applicationId = "com.cashora.app"`.
  - `Source-Code/android/app/src/main/kotlin/com/cashora/app/MainActivity.kt`: updated package to `com.cashora.app` and removed the old `com.example.rainwater_calculator` directory.
- Configured Material Design 3 theme (`Source-Code/lib/theme/app_theme.dart`) with Navy Blue (`#0F2744`), Teal (`#0D9488`), and White (`#FFFFFF`) in both light and dark modes.
- Added `Source-Code/lib/core/app_constants.dart` and `Source-Code/lib/routes/app_routes.dart` (`CashoraTab` and `AppRoutes`).
- Implemented responsive application shell (`Source-Code/lib/app.dart`, `Source-Code/lib/main.dart`) with `NavigationBar` on compact screens and `NavigationRail` on screens `>= 720px`, plus Light/Dark theme toggling.
- Implemented four functional screens:
  - `Source-Code/lib/screens/home_screen.dart`
  - `Source-Code/lib/screens/modules_screen.dart`
  - `Source-Code/lib/screens/checklist_screen.dart`
  - `Source-Code/lib/screens/quiz_screen.dart`
- Removed legacy template screens (`dashboard_screen.dart`, `calculator_screen.dart`, `history_screen.dart`, `guide_screen.dart`) and updated `Source-Code/test/widget_test.dart`.

### Verification
- `flutter pub get`: Passed.
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (2 widget tests: navigation tab switching and light/dark theme toggle).

---

## Stage 2: Reusable UI Design System (Theme, Typography, Components & Responsive Layouts)
**Date:** 2026-12-31

### Changes Implemented
- Added color and typography tokens:
  - `Source-Code/lib/theme/app_colors.dart` (`AppColors` with Navy Blue `#0F2744`, Teal `#0D9488`, White `#FFFFFF`, dark surfaces, and semantic colors).
  - `Source-Code/lib/theme/app_typography.dart` (`AppTypography.buildTextTheme` for light and dark text hierarchies).
  - Updated `Source-Code/lib/theme/app_theme.dart` with complete Material Design 3 `AppTheme.light` and `AppTheme.dark` configurations including `iconTheme`, `cardTheme`, `filledButtonTheme`, `outlinedButtonTheme`, and `textButtonTheme`.
- Created reusable design-system components in `Source-Code/lib/widgets/`:
  - `cashora_buttons.dart` (`CashoraPrimaryButton`, `CashoraSecondaryButton`)
  - `cashora_card.dart` (`CashoraCard`)
  - `cashora_icon_badge.dart` (`CashoraIconBadge`)
  - `cashora_section_header.dart` (`CashoraSectionHeader`)
  - `responsive_layout.dart` (`ResponsiveLayout` with 600px/900px column breakpoints)
- Refactored `home_screen.dart`, `modules_screen.dart`, `checklist_screen.dart`, and `quiz_screen.dart` to use the shared design system.
- Added `Source-Code/test/design_system_test.dart` covering theme tokens, responsive breakpoints, and reusable widget interactions.
- Updated `README.md` with theme and component architecture documentation.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`5` tests passed across `design_system_test.dart` and `widget_test.dart`).

---

## Stage 3: Animated Splash Screen, Branding & Launcher Icons
**Date:** 2026-12-31

### Changes Implemented
- Generated `assets/icon.png` (`512x512` Navy Blue, Teal, and White ATM safety shield icon) and ran `dart run flutter_launcher_icons` to generate Android `ic_launcher` mipmap icons under `Source-Code/android/app/src/main/res/`.
- Updated `Source-Code/lib/core/app_constants.dart` with `appTagline = 'Your safety, our priority.'` and `splashDuration = Duration(milliseconds: 2200)`.
- Created `Source-Code/lib/widgets/cashora_logo.dart` (`CashoraLogo` ATM safety shield emblem).
- Created `Source-Code/lib/screens/splash_screen.dart` (`SplashScreen`) with fade/scale entrance animations, `CashoraLogo`, `Cashora` title, `"Your safety, our priority."` tagline, progress indicator, and automatic navigation to `_CashoraShell`.
- Integrated `SplashScreen` into `Source-Code/lib/app.dart` (`AnimatedSwitcher` transition) and added `AppRoutes.splash` in `Source-Code/lib/routes/app_routes.dart`.
- Added `Source-Code/test/splash_screen_test.dart` and updated `Source-Code/test/widget_test.dart`.

### Verification
- `dart run flutter_launcher_icons`: Passed (`Successfully generated launcher icons`).
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`6` tests passed across `design_system_test.dart`, `splash_screen_test.dart`, and `widget_test.dart`).

---

## Stage 4: Three-Screen Onboarding Flow & Local Completion Persistence
**Date:** 2026-12-31

### Changes Implemented
- Created `Source-Code/lib/services/onboarding_service.dart` (`OnboardingService`) using `SharedPreferences` (`cashora_onboarding_completed`) to read and persist onboarding completion status locally.
- Created `Source-Code/lib/screens/onboarding_screen.dart` (`OnboardingScreen`) with three pages:
  1. **ATM Safety Essentials**
  2. **Fraud Prevention**
  3. **Know Your Customer Rights**
- Implemented `PageView` navigation, animated dot page indicators, `Skip` action on pages 1–2, `Next` button, and `Get Started` button on page 3.
- Integrated onboarding into `Source-Code/lib/app.dart` and added `AppRoutes.onboarding` in `Source-Code/lib/routes/app_routes.dart`.
- Added `Source-Code/test/onboarding_screen_test.dart` and updated `Source-Code/test/widget_test.dart` and `Source-Code/test/splash_screen_test.dart`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`8` tests passed across `design_system_test.dart`, `onboarding_screen_test.dart`, `splash_screen_test.dart`, and `widget_test.dart`).

---

## Stage 5: Cashora Dashboard, Search, Categories, Daily Tip & Live Progress
**Date:** 2026-12-31

### Changes Implemented
- Created `Source-Code/lib/models/safety_module.dart` (`SafetyModule` catalog and category definitions).
- Created `Source-Code/lib/providers/cashora_progress_controller.dart` (`CashoraProgressController`) to synchronize explored modules, checklist completion, quiz score, and category filtering across screens.
- Developed `Source-Code/lib/screens/home_screen.dart` with:
  - Welcome hero section with privacy notice and primary CTAs
  - Live search bar filtering `SafetyModule.catalog` with clear action and direct category navigation
  - Live safety progress summary card (`Modules`, `Checklist`, `Quiz` chips + overall percentage bar)
  - Rotating Daily Safety Tip card with functional `Next Tip` button
  - Learning Categories grid (`Hardware Safety`, `PIN Protection`, `Personal Safety`, `Emergency Response`) navigating directly to filtered `ModulesScreen`
  - Quick Actions (`Pre-Visit Checklist`, `Take Safety Quiz`)
- Connected `ModulesScreen`, `ChecklistScreen`, `QuizScreen`, and `CashoraApp` to `CashoraProgressController`.
- Added `Source-Code/test/dashboard_test.dart` and updated `Source-Code/README.md` navigation flow diagram.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`10` tests passed across `dashboard_test.dart`, `design_system_test.dart`, `onboarding_screen_test.dart`, `splash_screen_test.dart`, and `widget_test.dart`).

---

## Stage 6: Detailed ATM Safety Modules (Explanations, Examples & Actionable Steps)
**Date:** 2026-12-31

### Changes Implemented
- Expanded `Source-Code/lib/models/safety_module.dart` with `explanation` and `example` fields across 7 modules covering:
  - **ATM Safety Fundamentals** (`ATM Fundamentals`)
  - **Preparation Before Visiting an ATM** (`Pre-Visit Prep`)
  - **Safe Surroundings & Timing** (`Personal Safety`)
  - **PIN Privacy & Shoulder Surfing** (`PIN Protection`)
  - **Inspecting the ATM & Card Reader** (`Hardware Safety` — card protection & skimmer detection)
  - **Safe Transactions & Completion** (`Safe Transactions`)
  - **Card Retention & Failed Dispense** (`Emergency Response`)
- Updated `Source-Code/lib/providers/cashora_progress_controller.dart` so `totalModules` dynamically tracks `SafetyModule.catalog.length`.
- Updated `Source-Code/lib/screens/modules_screen.dart` to render scrollable **Explanation**, **Real-World Example**, and **Actionable Steps** sections in the module detail sheet.
- Added `Source-Code/test/modules_screen_test.dart`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`11` tests passed across all test suites).

---

## Stage 7: ATM Fraud Awareness Module (Warning Signs & Prevention Tips)
**Date:** 2026-12-31

### Changes Implemented
- Created `Source-Code/lib/models/fraud_threat.dart` (`FraudThreat` catalog) covering 6 ATM fraud types with severity levels (`Critical` / `High Risk`), `warningSigns`, and `preventionTips`:
  1. **Card Trapping**
  2. **Card Skimming**
  3. **Shoulder Surfing**
  4. **Fake Assistance**
  5. **Suspicious Devices**
  6. **ATM & Banking Phishing**
- Created `Source-Code/lib/screens/fraud_awareness_screen.dart` (`FraudAwarenessScreen`) with severity filter chips (`All`, `Critical`, `High Risk`) and scrollable detail sheets displaying **Warning Signs** and **Prevention Tips**.
- Added `CashoraTab.fraud` and `AppRoutes.fraud` in `Source-Code/lib/routes/app_routes.dart`, wired `FraudAwarenessScreen` in `Source-Code/lib/app.dart`, and added a `Fraud Awareness` quick action button in `Source-Code/lib/screens/home_screen.dart`.
- Added `Source-Code/test/fraud_awareness_test.dart`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`12` tests passed across all test suites).

---

## Stage 8: Indian Banking Customer-Rights Module (Verified RBI Sources)
**Date:** 2026-12-31

### Changes Implemented
- Verified Indian banking customer-rights rules against official Reserve Bank of India (RBI) sources:
  - `RBI/2019-20/67` (`DPSS.CO.PD No.629/02.01.014/2019-20`, September 20, 2019; effective October 15, 2019): `T + 5` calendar days auto-reversal for failed ATM transactions and ₹100/day suo moto compensation.
  - `RBI/2017-18/15` (`DBR.No.Leg.BC.78/09.07.005/2017-18`, July 6, 2017): Zero liability within 3 working days for third-party breaches, 10 working days shadow reversal, 90-day resolution, burden of proof on the bank, and customer responsibilities.
  - Reserve Bank – Integrated Ombudsman Scheme, 2021 (November 12, 2021): 30-day bank complaint window and free escalation via `https://cms.rbi.org.in`, `crpc@rbi.org.in`, or toll-free `14448`.
- Created `Source-Code/lib/models/customer_right.dart` covering Failed Transactions, Unauthorized Withdrawals, Complaints, Receipts, Customer Responsibilities, and Grievance Procedures with circular titles, dates, and URLs.
- Created `Source-Code/lib/screens/customer_rights_screen.dart` (`CustomerRightsScreen`), registered `AppRoutes.rights` in `app_routes.dart` & `app.dart`, and added `Customer Rights (RBI)` quick action in `home_screen.dart`.
- Added `Source-Code/test/customer_rights_test.dart`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`13` tests passed across all test suites).

---

## Stage 9: Step-by-Step ATM Issue Solutions
**Date:** 2026-12-31

### Changes Implemented
- Created `Source-Code/lib/models/atm_solution.dart` (`AtmSolution` catalog) with urgency tags, RBI/action timelines, and step-by-step checklists for 6 scenarios:
  1. **Cash Not Received**
  2. **Incorrect Cash Dispensed**
  3. **Retained Card**
  4. **Failed Transaction**
  5. **Suspicious ATM Activity**
  6. **Unauthorized Withdrawals**
- Created `Source-Code/lib/screens/solutions_screen.dart` (`SolutionsScreen` and interactive `_SolutionStepsPage` with live step-completion progress bar, `Reset` action, and direct link to `CustomerRightsScreen`).
- Registered `AppRoutes.solutions` in `Source-Code/lib/routes/app_routes.dart` and `Source-Code/lib/app.dart`, and added the `ATM Issue Solutions` quick action in `Source-Code/lib/screens/home_screen.dart`.
- Added `Source-Code/test/solutions_screen_test.dart` and documented the solution flow in `README.md`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`14` tests passed across all test suites).

---

## Stage 10: Emergency Guide & Verified Indian Reporting Channels
**Date:** 2026-12-31

### Changes Implemented
- Verified Indian cybercrime and banking emergency channels:
  - **National Cyber Crime Helpline:** `1930` (24x7 toll-free) and `https://cybercrime.gov.in` (Ministry of Home Affairs / I4C).
  - **RBI Integrated Ombudsman Portal & Helpline:** `https://cms.rbi.org.in` and `14448`.
  - **Emergency Police / Public Safety:** `112`.
- Created `Source-Code/lib/models/emergency_guide.dart` (`EmergencyScenario` and `ReportingChannel`) covering:
  - **Suspected ATM Fraud**
  - **Lost or Stolen Card**
  - **Suspicious ATM Activity**
  - **Unauthorized Transactions**
- Created `Source-Code/lib/screens/emergency_guide_screen.dart` (`EmergencyGuideScreen`) with a prominent **Zero Sensitive Data Rule** banner, immediate-action sheets, bank-contact guidance (never requesting PINs, OTPs, CVVs, or passwords), and verified Indian reporting channels.
- Registered `AppRoutes.emergency` in `app_routes.dart` & `app.dart`, and added `Emergency Guide` quick action in `home_screen.dart`.
- Added `Source-Code/test/emergency_guide_test.dart` and updated `README.md`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`15` tests passed across all test suites).

---

## Stage 11: Illustrated Learning Guide (Before, During & After ATM Use)
**Date:** 2026-12-31

### Changes Implemented
- Created `Source-Code/lib/models/learning_stage.dart` (`LearningStage`) covering 3 illustrated stages:
  1. **Before ATM Use** (`Before You Approach the ATM`)
  2. **During ATM Use** (`While Using the ATM`)
  3. **After ATM Use** (`After Completing Your Transaction`)
- Created `Source-Code/lib/services/learning_guide_service.dart` (`LearningGuideService`) using `SharedPreferences` (`cashora_learning_guide_completed`) to persist completion status locally.
- Created `Source-Code/lib/screens/learning_guide_screen.dart` (`LearningGuideScreen`) featuring:
  - Illustrated Navy/Teal stage banner cards (`_StageIllustration`)
  - Top `LinearProgressIndicator` (`1 / 3` to `3 / 3`) and bottom animated dot indicators
  - Working `Previous`, `Next`, and `Complete Guide` navigation buttons
  - Live `In Progress` / `Completed` status chip in the AppBar
- Registered `AppRoutes.learningGuide` in `app_routes.dart` & `app.dart`, and added `Illustrated Guide` quick action in `home_screen.dart`.
- Added `Source-Code/test/learning_guide_test.dart` and updated `README.md`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`16` tests passed across all test suites).

---

## Stage 12: Multi-Level ATM Safety Quiz (Beginner, Intermediate & Advanced)
**Date:** 2026-12-31

### Changes Implemented
- Created `Source-Code/lib/models/quiz_question.dart` (`QuizDifficulty` enum and `QuizQuestion` catalog) with 9 multiple-choice questions across `Beginner`, `Intermediate`, and `Advanced` difficulty levels.
- Updated `Source-Code/lib/providers/cashora_progress_controller.dart` so `totalQuizQuestions` dynamically tracks `QuizQuestion.catalog.length`.
- Upgraded `Source-Code/lib/screens/quiz_screen.dart` with:
  - Difficulty filter chips (`Beginner`, `Intermediate`, `Advanced`)
  - Immediate answer validation (`Correct` / `Incorrect` indicators and color-coded option borders)
  - Detailed explanations for every question
  - Per-difficulty score calculation (`Score: X / Y (Z%)`) and `Retake` / `Reset All Answers` actions
- Added `Source-Code/test/quiz_screen_test.dart` and documented the quiz architecture in `README.md`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`17` tests passed across all test suites).

---

## Stage 13: Quiz Results, Answer Review, Retry & Downloadable Certificate
**Date:** 2026-12-31

### Changes Implemented
- Created `Source-Code/lib/services/certificate_service.dart` (`CertificateService`) generating a downloadable Navy Blue, Teal, and White vector SVG completion certificate (`cashora_certificate_<level>.svg`) with learner display name, difficulty level, score, percentage, and issue date.
- Created `Source-Code/lib/screens/quiz_results_screen.dart` (`QuizResultsScreen`) featuring:
  - Score & percentage summary with `Correct` / `Incorrect` chips
  - Live certificate preview card, optional display-name input, and `Download Certificate (SVG)` action
  - Full **Answer Review** listing user answer, correct answer, and explanation per question
  - `Retry Quiz` action that resets answers and returns to `QuizScreen`
- Updated `Source-Code/lib/screens/quiz_screen.dart` with `View Results & Certificate` navigation once all questions in the selected difficulty are answered.
- Added `Source-Code/test/quiz_results_test.dart` and updated `README.md`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`18` tests passed across all test suites).

---

## Stage 14: Local Bookmarks (Lessons, Safety Tips & Customer Rights)
**Date:** 2026-12-31

### Changes Implemented
- Created `Source-Code/lib/models/bookmark_item.dart` (`BookmarkType` and `BookmarkItem` with JSON serialization).
- Created `Source-Code/lib/services/bookmark_service.dart` (`BookmarkService`) persisting saved items locally in `SharedPreferences` (`cashora_bookmarks_v1`).
- Extended `Source-Code/lib/providers/cashora_progress_controller.dart` with `loadBookmarks()`, `isBookmarked()`, `toggleBookmark()`, and `removeBookmark()`.
- Created `Source-Code/lib/screens/bookmarks_screen.dart` (`BookmarksScreen`) with type filter chips (`All`, `Lesson`, `Safety Tip`, `Customer Right`), detail bottom sheets, empty state, and remove buttons.
- Added bookmark toggle buttons to:
  - `Source-Code/lib/screens/modules_screen.dart` (lessons)
  - `Source-Code/lib/screens/home_screen.dart` (Daily Safety Tip card + AppBar & Quick Action navigation to `Saved Bookmarks`)
  - `Source-Code/lib/screens/customer_rights_screen.dart` (customer-rights items)
- Registered `AppRoutes.bookmarks` in `app_routes.dart` & `app.dart`.
- Added `Source-Code/test/bookmarks_test.dart` and updated `README.md`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`20` tests passed across all test suites).

---

## Stage 15: Global Search (Lessons, Fraud, Rights, Solutions & Tips)
**Date:** 2026-12-31

### Changes Implemented
- Created `Source-Code/lib/models/global_search_item.dart` (`SearchSourceType`, `GlobalSearchItem`, `GlobalSearchIndex`) indexing all Cashora content:
  - Lessons (`SafetyModule.catalog`)
  - Fraud Types (`FraudThreat.catalog`)
  - Customer Rights (`CustomerRight.catalog`)
  - ATM Problems & Solutions (`AtmSolution.catalog`)
  - Safety Tips (`GlobalSearchIndex.safetyTips`)
- Created `Source-Code/lib/screens/global_search_screen.dart` (`GlobalSearchScreen`) with clickable suggestion chips, badged matching results with direct navigation, and a clear no-results state with `Clear Search`.
- Registered `AppRoutes.search` in `app_routes.dart` & `app.dart`, and added a `Global Search` action in `home_screen.dart`.
- Added `Source-Code/test/global_search_test.dart` and updated `README.md`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`21` tests passed across all test suites).

---

## Stage 16: Daily ATM Safety Tips Module (Categorized, Previous Tips & Sharing)
**Date:** 2026-12-31

### Changes Implemented
- Created `Source-Code/lib/models/daily_safety_tip.dart` (`DailySafetyTip`) with 6 categorized tips across `Hardware Check`, `PIN & Keypad`, `Surroundings`, and `Post-Transaction`.
- Created `Source-Code/lib/screens/daily_tips_screen.dart` (`DailyTipsScreen`) featuring:
  - Navy/Teal gradient featured **Today's Safety Tip** card with bookmark toggle and share button
  - Category filter chips (`All`, `Hardware Check`, `PIN & Keypad`, `Surroundings`, `Post-Transaction`)
  - **Browse Previous Tips** card list with date labels, category tags, bookmark toggles, and clipboard-based sharing (`Clipboard.setData` + confirmation SnackBar)
- Registered `AppRoutes.dailyTips` in `app_routes.dart` & `app.dart`, added `Daily Safety Tips` quick action in `home_screen.dart`, and linked `GlobalSearchIndex` to `DailySafetyTip.catalog`.
- Added `Source-Code/test/daily_tips_test.dart` and updated `README.md`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`22` tests passed across all test suites).

---

## Stage 17: Learning Progress Tracking & Progress Dashboard
**Date:** 2026-12-31

### Changes Implemented
- Created `Source-Code/lib/models/achievement.dart` (`Achievement.evaluate(...)`) evaluating 5 unlockable milestones (`Safety Starter`, `ATM Safety Scholar`, `Pre-Visit Pro`, `Fraud Defender`, `Prepared Saver`).
- Created `Source-Code/lib/screens/progress_dashboard_screen.dart` (`ProgressDashboardScreen`) displaying:
  - Overall readiness percentage and progress bar
  - Learning statistics grid (Completed Lessons, Quiz Score & Accuracy, Safety Checklist, Saved Bookmarks)
  - Achievements list with unlocked/locked status
- Registered `AppRoutes.progress` in `app_routes.dart` & `app.dart`, and added `Progress Dashboard` quick action in `home_screen.dart`.
- Added `Source-Code/test/progress_dashboard_test.dart` and updated `README.md`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`23` tests passed across all test suites).

---

## Stage 18: Unified Persistent Local Storage Architecture
**Date:** 2026-12-31

### Changes Implemented
- Created `Source-Code/lib/services/local_storage_service.dart` (`StoredProgressState` and `LocalStorageService`) backed by `shared_preferences` while preserving all existing user-data keys:
  - `cashora_onboarding_completed` (`OnboardingService`)
  - `cashora_bookmarks_v1` (`BookmarkService`)
  - `cashora_learning_guide_completed` (`LearningGuideService`)
  - `cashora_completed_lessons_v1` (completed lesson IDs)
  - `cashora_checklist_items_v1` (checked checklist indices)
  - `cashora_quiz_answers_v1` & `cashora_quiz_score_v1` (quiz answers & score)
  - `cashora_theme_mode_v1` (`light`, `dark`, or `system` theme setting)
- Connected `CashoraProgressController` (`loadAll()`, `loadProgress()`, and automatic save calls on lesson, checklist, quiz, and bookmark updates) and `CashoraApp` (startup hydration and persisted `ThemeMode` toggling).
- Added `Source-Code/test/local_storage_test.dart` and documented models and storage architecture in `README.md`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`24` tests passed across all test suites).

---

## Stage 19: Profile & Settings Screen
**Date:** 2026-12-31

### Changes Implemented
- Created `Source-Code/lib/screens/settings_screen.dart` (`SettingsScreen`) with:
  - Profile summary card showing readiness percentage, unlocked achievements, completed lessons, quiz score, and saved bookmarks, plus navigation to `ProgressDashboardScreen`
  - Theme selector (`System`, `Light`, `Dark`) persisted via `LocalStorageService`
  - Global text-size selector (`Compact 0.9x`, `Standard 1.0x`, `Large 1.15x`, `XL 1.3x`) applied via `MediaQuery.textScaler` in `CashoraApp`
  - Notification preference switches (`Learning Reminders`, `Daily ATM Safety Tip`)
  - `Reset Learning Progress` button with confirmation dialog (`AlertDialog`) that clears completed lessons, checklist items, and quiz scores while preserving bookmarks
- Registered `AppRoutes.settings` in `app_routes.dart` & `app.dart`, and added `Profile & Settings` icon button in `home_screen.dart`.
- Added `Source-Code/test/settings_screen_test.dart` and updated `README.md`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`25` tests passed across all test suites).

---

## Stage 20: Optional Local Learning Reminders & Daily ATM Safety Notifications
**Date:** 2026-12-31

### Changes Implemented
- Added `flutter_local_notifications: ^19.0.0` and `timezone: ^0.10.1` to `Source-Code/pubspec.yaml`.
- Configured Android compatibility:
  - Added `<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>` in `Source-Code/android/app/src/main/AndroidManifest.xml`.
  - Enabled `isCoreLibraryDesugaringEnabled = true` and added `com.android.tools:desugar_jdk_libs:2.1.4` in `Source-Code/android/app/build.gradle.kts`.
- Created `Source-Code/lib/services/notification_service.dart` (`NotificationBackend`, `FlutterLocalNotificationBackend`, `NotificationService`) handling permission requests, daily scheduled learning reminders (`id: 1001`), daily ATM safety tips (`id: 1002`), and cancellation when disabled.
- Updated `Source-Code/lib/screens/settings_screen.dart` with `Reminder Time` picker (`showTimePicker`) and `NotificationService.applyPreferences(...)`.
- Added `Source-Code/test/notification_service_test.dart`, updated `Source-Code/test/settings_screen_test.dart`, and updated `README.md`.

### Verification
- `flutter pub get`: Passed.
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`27` tests passed across all test suites).
- `flutter build apk --debug`: Passed (`Built build\app\outputs\flutter-apk\app-debug.apk`).

---

## Stage 21: Reference Library & External-Resource Handling
**Date:** 2026-12-31

### Changes Implemented
- Created `Source-Code/lib/models/reference_resource.dart` (`ReferenceCategory`, `ReferenceResource`) with 10 curated entries across:
  - **ATM Safety Info**
  - **Customer Rights** (`RBI/2019-20/67`, `RBI/2017-18/15`)
  - **Official Banking** (`https://www.rbi.org.in`, `https://www.npci.org.in`)
  - **Emergency Reporting** (`https://cms.rbi.org.in`, `https://cybercrime.gov.in`)
  - **Useful Contacts** (`1930`, `14448`, `112`)
- Created `Source-Code/lib/screens/reference_library_screen.dart` (`ReferenceLibraryScreen`) with category filter chips, selectable URLs/contacts, copy-to-clipboard buttons, and an **External Resource Safety** banner explaining domain verification (`.rbi.org.in`, `.gov.in`, `.org.in`) without embedded webviews or credential prompts.
- Registered `AppRoutes.references` in `app_routes.dart` & `app.dart`, and added `Reference Library` quick action in `home_screen.dart`.
- Added `Source-Code/test/reference_library_test.dart` and updated `README.md`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`28` tests passed across all test suites).

---

## Stage 22: Content Sharing, About, Help/FAQ & Contact Screens
**Date:** 2026-12-31

### Changes Implemented
- Created `Source-Code/lib/utils/share_helper.dart` (`ShareHelper.shareText`) for safe, formatted clipboard sharing, and added `Share Lesson` and `Share Right` actions to `modules_screen.dart` and `customer_rights_screen.dart`.
- Created `Source-Code/lib/screens/about_screen.dart` (`AboutScreen` with Cashora logo, version, mission, zero-credential notice, and `Share Cashora` button).
- Created `Source-Code/lib/screens/help_faq_screen.dart` (`HelpFaqScreen` with expandable `ExpansionTile` FAQs covering privacy, offline use, local storage, certificates, and RBI/cybercrime reporting).
- Created `Source-Code/lib/screens/contact_screen.dart` (`ContactScreen` with zero-credential privacy banner and copyable official Indian support/escalation contacts: `1930`, `https://cybercrime.gov.in`, `https://cms.rbi.org.in`, `support@cashora.edu.in`).
- Registered `AppRoutes.about`, `AppRoutes.help`, and `AppRoutes.contact` in `app_routes.dart` & `app.dart`, and linked them in `settings_screen.dart`.
- Added `Source-Code/test/support_screens_test.dart` and updated `README.md`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`31` tests passed across all test suites).

---

## Stage 23: Premium UI Polish (Cards, Badges, Illustrations & Transitions)
**Date:** 2026-12-31

### Changes Implemented
- Enhanced `Source-Code/lib/widgets/cashora_card.dart` with subtle light-mode elevation shadows and optional `semanticsLabel` support.
- Enhanced `Source-Code/lib/widgets/cashora_icon_badge.dart` with soft gradient fills, subtle accent borders, and `ExcludeSemantics` for cleaner screen-reader focus.
- Enhanced `Source-Code/lib/app.dart` (`_CashoraShell`) with `AnimatedSwitcher` (`220ms` ease-out/ease-in) tab transitions between `Home`, `Modules`, `Fraud`, `Checklist`, and `Quiz`.
- Enhanced `Source-Code/lib/screens/learning_guide_screen.dart` (`_StageIllustration`) with deeper Navy/Teal gradient framing, elevation, and bordered emblem rings.
- Preserved all existing user data, theme tokens, and features.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`31` tests passed across all test suites).

---

## Stage 24: Accessibility, Contrast, Font Scaling & Multi-Screen-Size Testing
**Date:** 2026-12-31

### Changes Implemented
- Strengthened light/dark text contrast tokens in `Source-Code/lib/theme/app_colors.dart` (`slateText: #0F172A`, `slateMuted: #475569`, `darkMuted: #CBD5E1`).
- Added semantic heading annotation (`Semantics(header: true)`) in `Source-Code/lib/widgets/cashora_section_header.dart` and semantic button labels on category cards in `Source-Code/lib/screens/home_screen.dart`.
- Combined system/device `TextScaler` with user text-size preference (`clamp(0.85, 1.45)`) in `Source-Code/lib/app.dart`.
- Fixed compact-screen (`360px` at `1.35x` font scale) overflow in `home_screen.dart` AppBar title and progress header using `Flexible`/`Expanded` with `TextOverflow.ellipsis`.
- Added `Source-Code/test/responsive_accessibility_test.dart` verifying zero-overflow layouts across:
  - Compact phone (`360x780` with `1.35x` text scale & `NavigationBar`)
  - Tablet (`768x1024` with `NavigationRail`)
  - Desktop/Landscape (`1200x800` with `NavigationRail`)
- Updated `README.md`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`33` tests passed across all test suites).

---

## Stage 25: 100+ Quiz Questions, Timed/Daily Quizzes, Scenarios & Activities
**Date:** 2026-12-31

### Changes Implemented
- Expanded `Source-Code/lib/models/quiz_question.dart` to **107 distinct ATM safety questions** across `Beginner`, `Intermediate`, and `Advanced` levels, including scenario-based questions (`isScenario`) and deterministic 5-question `QuizQuestion.dailyQuestions(date)`.
- Updated `Source-Code/lib/screens/quiz_screen.dart` with `Standard`, `Timed Quiz` (3-minute countdown timer), and `Daily Quiz` modes.
- Created `Source-Code/lib/screens/activities_screen.dart` (`ActivitiesScreen`) with interactive drills (`Spot the Skimmer Drill`, `PIN Shielding Simulation`, `Retained Card Triage`) and registered `AppRoutes.activities`.
- Added `Source-Code/test/activities_test.dart` and updated `README.md` and affected test expectations.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`36` tests passed across all test suites).

---

## Stage 26: Gamification (Points, Badges, Streaks, Levels & Duplicate-Reward Prevention)
**Date:** 2026-12-31

### Changes Implemented
- Created `Source-Code/lib/models/gamification_state.dart` (`GamificationLevel` 5 tiers from `ATM Novice` to `Cashora Master`, `GamificationChallenge`, `GamificationBadge`).
- Created `Source-Code/lib/services/gamification_service.dart` (`GamificationService`) persisting XP points, daily streaks, and claimed reward IDs in `SharedPreferences`, with idempotent `claimReward(...)` strictly preventing duplicate reward claims.
- Created `Source-Code/lib/screens/gamification_screen.dart` (`GamificationScreen`) displaying current level, XP progress bar, daily streak, badges, and claimable challenges.
- Registered `AppRoutes.rewards` in `app_routes.dart` & `app.dart`, and added `Rewards & Streaks` quick action in `home_screen.dart`.
- Added `Source-Code/test/gamification_test.dart` and updated `README.md`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`38` tests passed across all test suites).

---

## Stage 27: Expanded ATM Education (Case Studies, Practical Activities & Indian Guidance)
**Date:** 2026-12-31

### Changes Implemented
- Expanded `Source-Code/lib/models/safety_module.dart` (`SafetyModule`) with `caseStudy`, `practicalActivity`, and `indianGuidance` fields across all 7 ATM safety modules.
- Updated `Source-Code/lib/screens/modules_screen.dart` detail bottom sheets to render **Case Study**, **Practical Activity**, and **Verified Indian Banking Guidance** (`RBI/2019-20/67`, `RBI/2017-18/15`, `RB-IOS 2021`, `1930`, `112`, `cms.rbi.org.in`, `cybercrime.gov.in`).
- Updated `Source-Code/test/modules_screen_test.dart` and `README.md`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`38` tests passed across all test suites).

---

## Stage 28: Secure Authentication & Session Management
**Date:** 2026-12-31

### Changes Implemented
- Created `Source-Code/lib/models/auth_user.dart` (`AuthUser`) and `Source-Code/lib/services/auth_service.dart` (`AuthService`, `AuthResult`, `ExternalAuthProvider` hook for optional Google/Firebase Sign-In).
- Implemented registration, login, logout, password reset, email verification, Remember Me, and session restoration using salted iterative password hashing (never storing plain-text passwords or banking credentials) and preserving all learning data on logout.
- Created `Source-Code/lib/screens/auth_screen.dart` (`AuthScreen`) with Login/Register/Reset segmented view, validation, password visibility toggle, Remember Me checkbox, email verification actions, and optional Google Sign-In button.
- Registered `AppRoutes.auth` in `app_routes.dart` & `app.dart`, and linked from `home_screen.dart` and `settings_screen.dart`.
- Added `Source-Code/test/auth_test.dart` and updated `README.md`.

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`40` tests passed across all test suites).

---

## Stage 29: Android Release Verification & APK Build
**Date:** 2026-12-31

### Release Verification
- Verified `Source-Code/android/app/build.gradle.kts` (`namespace = "com.cashora.app"`, `applicationId = "com.cashora.app"`, `isCoreLibraryDesugaringEnabled = true`), `Source-Code/android/app/src/main/AndroidManifest.xml` (`android:label="Cashora"`, `POST_NOTIFICATIONS`), and `Source-Code/pubspec.yaml` (`name: cashora`, `version: 1.0.0+1`).
- Ran `flutter analyze`: Passed (`No issues found!`).
- Ran `flutter test`: Passed (`40` tests passed across all 26 test files).
- Built release APK: `flutter build apk --release` -> `Source-Code/build/app/outputs/flutter-apk/app-release.apk` (`51.4 MB`).
- Copied release artifact to `apk/Cashora.apk` (`53,885,705` bytes).

---

## Stage 30: Auth Entry Gate & Updated Release APK
**Date:** 2026-12-31

### Changes Implemented
- Updated `Source-Code/lib/app.dart` (`CashoraApp` with `requireAuth = true`) so `AuthScreen` gates entry to the application right after `SplashScreen` / `OnboardingScreen`, automatically transitioning to `_CashoraShell` upon login/registration and returning to `AuthScreen` on logout.
- Added entry-gate widget test in `Source-Code/test/auth_test.dart` and updated existing shell tests to pass `requireAuth: false` where testing post-auth screens directly.
- Rebuilt `flutter build apk --release` and updated `apk/Cashora.apk` (`51.4 MB`).

### Verification
- `flutter analyze`: Passed (`No issues found!`).
- `flutter test`: Passed (`41` tests passed across all test suites).
- `flutter build apk --release`: Passed (`apk/Cashora.apk`).
