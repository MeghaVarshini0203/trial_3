# Cashora — ATM Safety Education

> **Platform:** Android (Flutter)  
> **Package ID:** `com.cashora.app`  
> **Version:** `1.0.0+1`  
> **Status:** Initial Foundation & Navigation Shell Configured

---

## Project Overview

**Cashora** is a Flutter Android application designed to educate users on safe ATM usage, fraud prevention, and emergency response without ever collecting or storing sensitive banking data such as PINs, OTPs, card numbers, or account credentials. It provides structured safety modules, a pre-transaction readiness checklist, and an interactive knowledge quiz inside a responsive Material Design 3 interface with light and dark modes.

---

## Problem Statement

ATM users—especially first-time cardholders, senior citizens, and travelers—frequently encounter physical and social-engineering threats at cash machines, including:
- Card skimmers and tampered reader bezels
- Shoulder surfing and hidden pinhole cameras over keypads
- Distraction scams or unsolicited "help" when a card is retained
- Uncertainty about immediate steps to take when cash is not dispensed or a card is trapped

Existing banking portals rarely offer an offline-friendly, interactive, hands-on safety guide that users can review before or during an ATM visit. Cashora addresses this gap with clear, actionable, zero-credential ATM safety education.

---

## Objectives

1. **Educate on Hardware & PIN Safety:** Help users identify physical tampering, skimming overlays, and PIN-exposure risks.
2. **Provide Actionable Pre-Visit Verification:** Offer an interactive 6-point ATM safety checklist with live progress tracking.
3. **Reinforce Learning via Assessment:** Include an interactive ATM safety quiz with instant explanations and score feedback.
4. **Ensure Accessible Material 3 UX:** Deliver a clean Navy Blue (`#0F2744`), Teal (`#0D9488`), and White (`#FFFFFF`) Material Design 3 interface supporting both light and dark modes and responsive layouts (`NavigationBar` on mobile, `NavigationRail` on wider screens).
5. **Maintain Strict Privacy:** Never request, process, or store real ATM PINs, OTPs, card numbers, or banking credentials.

---

## Technology Stack

| Category | Technology / Package |
|---|---|
| **Framework** | Flutter `3.50.3` (stable) |
| **Language** | Dart `^3.14.3` |
| **UI System** | Material Design 3 (`material_ui: ^1.14.0`) |
| **Local Persistence** | `shared_preferences: ^2.5.3` |
| **Linting & Analysis** | `flutter_lints: ^6.0.0`, `flutter analyze` |
| **Testing** | `flutter_test` |
| **Android Config** | Gradle Kotlin DSL (`com.cashora.app`, `android:label="Cashora"`) |

---

## Architecture

Cashora follows a modular, layered Flutter architecture separating configuration, theming, routing, and feature screens:

```mermaid
flowchart TD
    Main["main.dart<br/>Entry Point"] --> App["app.dart<br/>CashoraApp (ThemeMode + Shell State)"]
    App --> Theme["theme/<br/>app_colors, app_typography, app_theme"]
    App --> Routes["routes/app_routes.dart<br/>CashoraTab & AppRoutes"]
    App --> Splash["screens/splash_screen.dart<br/>Animated Splash + CashoraLogo"]
    Splash -- "First Launch" --> Onboarding["screens/onboarding_screen.dart<br/>3-Page Onboarding + SharedPreferences"]
    Onboarding -- "Skip / Get Started" --> Auth["screens/auth_screen.dart<br/>Login / Register Gate"]
    Splash -- "Returning User" --> Auth
    Auth -- "Signed In" --> Shell["_CashoraShell<br/>Responsive NavigationBar / NavigationRail"]
    Shell --> Widgets["widgets/<br/>Buttons, Card, IconBadge, SectionHeader, ResponsiveLayout"]
    Widgets --> Home["screens/home_screen.dart<br/>Dashboard & Theme Toggle"]
    Widgets --> Modules["screens/modules_screen.dart<br/>ATM Safety Modules + Detail Sheet"]
    Widgets --> Checklist["screens/checklist_screen.dart<br/>Interactive 6-Point Safety Checklist"]
    Widgets --> Quiz["screens/quiz_screen.dart<br/>ATM Safety Quiz & Explanations"]
```

### UI Design System & Component Architecture

Cashora uses a centralized Material Design 3 design system built around **Navy Blue (`#0F2744`)**, **Teal (`#0D9488`)**, and **White (`#FFFFFF`)** with full Light and Dark theme parity:

| Layer | File | Purpose |
|---|---|---|
| **Color Tokens** | `lib/theme/app_colors.dart` | Navy, Teal, White, Slate, Dark Surface, and semantic status colors |
| **Typography** | `lib/theme/app_typography.dart` | `AppTypography.buildTextTheme` defining `headline*`, `title*`, `body*`, and `label*` scales |
| **Themes** | `lib/theme/app_theme.dart` | `AppTheme.light` and `AppTheme.dark` configuring `ColorScheme`, `AppBarTheme`, `CardThemeData`, `IconThemeData`, `NavigationBarThemeData`, `FilledButtonThemeData`, `OutlinedButtonThemeData`, and `TextButtonThemeData` |
| **Buttons** | `lib/widgets/cashora_buttons.dart` | `CashoraPrimaryButton` and `CashoraSecondaryButton` with optional icons and full-width support |
| **Cards** | `lib/widgets/cashora_card.dart` | `CashoraCard` with unified 18px radius, subtle light-mode shadow, optional `InkWell` tap handling, and `semanticsLabel` support |
| **Icon Badges** | `lib/widgets/cashora_icon_badge.dart` | `CashoraIconBadge` rendering accent-tinted gradient circular icon containers |
| **Section Headers** | `lib/widgets/cashora_section_header.dart` | `CashoraSectionHeader` for consistent section titles and trailing actions |
| **Responsive Layout** | `lib/widgets/responsive_layout.dart` | `ResponsiveLayout` constraining content (`maxWidth: 840`) and computing `1` (< 600px), `2` (>= 600px), or `3` (>= 900px) columns |
| **ATM Safety Quiz** | `lib/models/quiz_question.dart`, `lib/screens/quiz_screen.dart`, `lib/screens/activities_screen.dart` | 107 ATM safety & scenario questions across `Beginner`, `Intermediate`, and `Advanced` levels, `Standard` / `Timed Quiz` / `Daily Quiz` modes, and interactive hands-on learning activities |
| **Quiz Results & Certificate** | `lib/screens/quiz_results_screen.dart`, `lib/services/certificate_service.dart` | Detailed score & percentage breakdown, correct/incorrect answer review with explanations, `Retry Quiz` flow, and downloadable SVG completion certificate |
| **Bookmarks** | `lib/models/bookmark_item.dart`, `lib/services/bookmark_service.dart`, `lib/screens/bookmarks_screen.dart` | Local `SharedPreferences` bookmarks for Lessons, Daily Safety Tips, and RBI Customer Rights with category filters and removal |
| **Global Search** | `lib/models/global_search_item.dart`, `lib/screens/global_search_screen.dart` | Unified search across Lessons, Fraud Types, Customer Rights, ATM Solutions, and Safety Tips with suggestions, badged results, and empty-state recovery |
| **Daily Safety Tips** | `lib/models/daily_safety_tip.dart`, `lib/screens/daily_tips_screen.dart` | Categorized daily & previous ATM safety tips with Navy/Teal featured card, bookmark toggles, and clipboard sharing |
| **Progress Dashboard** | `lib/models/achievement.dart`, `lib/screens/progress_dashboard_screen.dart` | Overall readiness percentage, completed lessons, quiz score/accuracy, checklist stats, and unlockable achievements |
| **Gamification & Rewards** | `lib/models/gamification_state.dart`, `lib/services/gamification_service.dart`, `lib/screens/gamification_screen.dart` | XP points, 5 progression levels (`ATM Novice` to `Cashora Master`), daily streaks, badges, challenges, and idempotent duplicate-reward prevention (`cashora_claimed_rewards_v1`) |
| **Expanded ATM Education** | `lib/models/safety_module.dart`, `lib/screens/modules_screen.dart` | Detailed lessons enriched with real-world Indian ATM case studies, practical activities, and verified RBI banking guidance |
| **Local Storage Architecture** | `lib/services/local_storage_service.dart`, `lib/services/bookmark_service.dart`, `lib/services/onboarding_service.dart`, `lib/services/learning_guide_service.dart` | Persistent `SharedPreferences` storage for onboarding, bookmarks (`cashora_bookmarks_v1`), learning guide, completed lessons (`cashora_completed_lessons_v1`), checklist (`cashora_checklist_items_v1`), quiz results (`cashora_quiz_answers_v1`, `cashora_quiz_score_v1`), and theme setting (`cashora_theme_mode_v1`) |
| **Profile & Settings** | `lib/screens/settings_screen.dart` | Learning statistics & achievements summary, `System`/`Light`/`Dark` theme selector, global text-size scaling (`0.9x`–`1.3x`), notification preferences, and reset-progress confirmation |
| **Local Notifications** | `lib/services/notification_service.dart`, `android/app/src/main/AndroidManifest.xml`, `android/app/build.gradle.kts` | Optional local learning reminders & daily ATM safety notifications via `flutter_local_notifications` (`POST_NOTIFICATIONS`, core library desugaring, reminder time picker) |
| **Reference Library** | `lib/models/reference_resource.dart`, `lib/screens/reference_library_screen.dart` | Curated ATM safety info, RBI customer rights, official banking links (`.rbi.org.in`, `.gov.in`, `.org.in`), emergency reporting links, and copyable helplines (`1930`, `14448`, `112`) with safe external-resource handling |
| **Content Sharing & Support** | `lib/utils/share_helper.dart`, `lib/screens/about_screen.dart`, `lib/screens/help_faq_screen.dart`, `lib/screens/contact_screen.dart` | Formatted clipboard content sharing across lessons, rights, and tips, plus About, expandable Help/FAQ, and zero-credential Contact & Support screens |
| **Authentication & Session** | `lib/models/auth_user.dart`, `lib/services/auth_service.dart`, `lib/screens/auth_screen.dart` | Registration, login, logout, password reset, email verification, Remember Me, password visibility, salted key-stretched password hashing (no plain-text passwords), and optional `ExternalAuthProvider` Google Sign-In hook |
| **Splash & Branding** | `lib/screens/splash_screen.dart`, `lib/widgets/cashora_logo.dart`, `assets/icon.png` | Animated ATM safety shield splash screen with tagline `"Your safety, our priority."`, auto-navigation, and generated Android launcher icons (`flutter_launcher_icons`) |
| **Onboarding** | `lib/screens/onboarding_screen.dart`, `lib/services/onboarding_service.dart` | 3-page onboarding flow (ATM Safety, Fraud Prevention, Customer Rights) with `Next`, `Skip`, `Get Started`, page indicators, and `SharedPreferences` completion persistence |

### Navigation Flow

```mermaid
flowchart LR
    Root["/ (Root Shell)"] --> Splash["Splash (/splash)"]
    Splash -- "First Launch" --> Onboarding["Onboarding (/onboarding)"]
    Splash -- "Returning User" --> Home["Home (/home)"]
    Onboarding -- "Skip / Get Started" --> Home
    Home -- "Search / Category / Safety Modules" --> Modules["Modules (/modules)"]
    Home -- "Fraud Awareness Quick Action" --> Fraud["Fraud (/fraud)"]
    Home -- "Customer Rights (RBI)" --> Rights["Customer Rights (/rights)"]
    Home -- "ATM Issue Solutions" --> Solutions["Solutions (/solutions)"]
    Home -- "Emergency Guide" --> Emergency["Emergency Guide (/emergency)"]
    Home -- "Illustrated Guide" --> Guide["Illustrated Learning Guide (/learning-guide)<br/>Before -> During -> After (Completed)"]
    Home -- "Saved Bookmarks" --> Bookmarks["Saved Bookmarks (/bookmarks)<br/>View, Filter & Remove"]
    Solutions -- "Select Issue" --> Steps["_SolutionStepsPage<br/>Step-by-Step Progress + RBI Rights Link"]
    Home -- "Pre-Visit Checklist / Progress Chip" --> Checklist["Checklist (/checklist)"]
    Home -- "Take Quiz / Progress Chip" --> Quiz["Quiz (/quiz)"]
    Modules -- "Tap Module Card" --> Sheet["Modal Bottom Sheet<br/>Step-by-Step Guidance"]
```

---

## Folder Structure

```text
greatest/
├── Source-Code/
│   ├── android/
│   │   └── app/
│   │       ├── build.gradle.kts                 # namespace & applicationId: com.cashora.app
│   │       └── src/main/
│   │           ├── AndroidManifest.xml          # android:label="Cashora"
│   │           └── kotlin/com/cashora/app/
│   │               └── MainActivity.kt
│   ├── lib/
│   │   ├── core/
│   │   │   └── app_constants.dart               # App name, tagline, version, privacy notice
│   │   ├── models/                              # Reserved for domain models
│   │   ├── providers/                           # Reserved for state providers
│   │   ├── routes/
│   │   │   └── app_routes.dart                  # CashoraTab enum & AppRoutes constants
│   │   ├── screens/
│   │   │   ├── home_screen.dart                 # Hero banner, pillars, theme toggle
│   │   │   ├── modules_screen.dart              # Safety modules & detail bottom sheets
│   │   │   ├── checklist_screen.dart            # Interactive checklist & progress bar
│   │   │   └── quiz_screen.dart                 # Interactive quiz with explanations
│   │   ├── services/                            # Reserved for local persistence services
│   │   ├── theme/
│   │   │   └── app_theme.dart                   # Navy/Teal/White Material 3 light & dark themes
│   │   ├── utils/                               # Reserved for utilities
│   │   ├── widgets/                             # Reserved for shared widgets
│   │   ├── app.dart                             # CashoraApp & responsive _CashoraShell
│   │   └── main.dart                            # Application entry point
│   ├── test/
│   │   └── widget_test.dart                     # Navigation & theme toggle widget tests
│   └── pubspec.yaml                             # Package name: cashora, SDK ^3.14.3
├── apk/                                         # Release APK output directory
├── assets/                                      # App icons & screenshots
├── CHANGELOG.md                                 # Commit progression log
├── DEVELOPMENT_LOG.md                           # Stage-by-stage development & verification log
└── README.md                                    # Project documentation
```

---

## Getting Started

### Prerequisites
- Flutter SDK `3.50.3` or compatible (`Dart ^3.14.3`)
- Android Studio / Android SDK & JDK 17

### Run & Verify Locally
```bash
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter run
```

---

## Verification Summary

| Check | Command | Result |
|---|---|---|
| Dependencies | `flutter pub get` | Passed |
| Static Analysis | `flutter analyze` | Passed (`No issues found!`) |
| Widget & Unit Tests | `flutter test` | Passed (`41` tests passed across all 26 test files including auth entry-gate test) |
| Android Compatibility Build | `flutter build apk --debug` | Passed (`app-debug.apk` built cleanly with `flutter_local_notifications` & desugaring) |
| Android Release APK | `flutter build apk --release` | Passed (`apk/Cashora.apk` — `51.4 MB` / `53,885,705` bytes) |

---

## Official RBI References (Verified)

| Topic | Official RBI Circular / Scheme | Date | Reference |
|---|---|---|---|
| **Failed ATM Transactions (`T + 5` Days, ₹100/day)** | `RBI/2019-20/67` (`DPSS.CO.PD No.629/02.01.014/2019-20`) | September 20, 2019 (Effective October 15, 2019) | https://www.rbi.org.in |
| **Unauthorized Withdrawals & Limiting Liability** | `RBI/2017-18/15` (`DBR.No.Leg.BC.78/09.07.005/2017-18`) | July 6, 2017 | https://www.rbi.org.in |
| **Complaints & Grievance Redressal** | Reserve Bank – Integrated Ombudsman Scheme, 2021 (RB-IOS) | November 12, 2021 | https://cms.rbi.org.in (Helpline: `14448`) |
| **National Cyber Crime Reporting** | Ministry of Home Affairs / I4C Cyber Crime Portal | Active 24x7 | https://cybercrime.gov.in (Helpline: `1930`, Police: `112`) |
