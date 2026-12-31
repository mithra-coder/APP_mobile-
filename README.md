# MarabuBridge

> **Tagline:** Connecting Generations Through Traditional skills  
> **Platform:** Android (Flutter)  
> **Package ID:** `com.example.marabu_bridge`  
> **Latest Release:** `v1.0.0` (`apk/marabu_bridge-1.0.0.apk` once built with Flutter SDK)  
> **Status:** Complete Prototype — All 25 Prompts Implemented

---

## Description

**MarabuBridge** is an offline-first mobile application inspired by Indian traditional culture that connects master artisans with learners. Built with Material 3 warm earthy pigments (terracotta, turmeric gold, peacock teal, sandstone, and carved teak dark mode), traditional kolam/mandala vector patterns, and readable serif/sans typography, it preserves living crafts in a calm, accessible experience.

---

## Key Features

- **Splash Screen:** Animated MarabuBridge lotus-mandala logo, app name, and tagline.
- **Authentication:** Registration (Artisan or Learner), Login with validation and password visibility toggle, and Logout.
- **Role-Based Dashboards:** Dedicated **Artisan Studio** and **Learner Hub** with profile details, metrics, and navigation menus.
- **Profiles:** Detailed **Artisan Profile** (photo emblem/URL, skill, experience, location, language, bio) and **Learner Profile** (interests, preferred skills, goals).
- **Skill Categories & Browsing:** Pottery, Weaving, Wood Carving, Traditional Painting, and Embroidery with visual cards, multi-filtering (category, location, skill name), and keyword search.
- **Detailed Skill Pages:** Description, history & heritage, required materials checklist, difficulty level, and artisan details.
- **Mentorship Workflow:** Learners send requests; artisans view, accept, or reject; learners track `Pending` / `Accepted` / `Rejected` status.
- **Learning Section:** Artisans upload traditional skill lessons (title, category, description, image URL, video link) for learners to browse.
- **Hands-On Activities:** Interactive materials checklists and step-by-step guidance counters.
- **Progress Tracker:** Overall learning progress percentage, completed lessons, and ongoing activities.
- **In-App Messaging:** Topic-tagged (`Mentorship` / `Lesson`) chat interface between artisans and learners.
- **Session Booking:** Date picker/upcoming chips, preferred time slots, optional notes, and requested sessions list.
- **Ratings & Feedback:** 1–5 star reviews for artisans, mentorship sessions, and learning experiences.
- **Heritage Library:** Searchable articles on techniques, cultural background, history, and preservation.
- **Notifications:** In-app notification center triggered by mentorship requests, approvals, new lessons, sessions, and messages.
- **Offline Database Facade:** Unified `AppDatabase` (`lib/services/app_database.dart`) managing all collections locally via `SharedPreferences` (passwords are never stored in plain text).

---

## Technology Used

| Category | Technology / Tool |
|---|---|
| **Framework & Language** | Flutter, Dart |
| **UI & Design** | Material 3 (`material_ui`), custom kolam/mandala `CustomPainter` widgets |
| **Persistence** | `SharedPreferences` behind `AppDatabase` & `LocalStorageService` |
| **Testing** | `flutter_test` (`Source-Code/test/widget_test.dart`) |
| **Version Control** | Git, GitHub (`commit-progression-changelog-builder` workflow) |

---

## Generate Release APK & App Bundle

Ensure Flutter SDK and Android SDK are installed and on `PATH`:

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter build apk --release
flutter build appbundle --release
```

Copy outputs to `apk/`:
- `Source-Code/build/app/outputs/flutter-apk/app-release.apk` → `apk/marabu_bridge-1.0.0.apk`
- `Source-Code/build/app/outputs/bundle/release/app-release.aab` → `apk/marabu_bridge-1.0.0.aab`

For Play Store signing, copy `Source-Code/android/key.properties.example` to `Source-Code/android/key.properties` and fill in your keystore credentials (never commit `key.properties` or `.jks`/`.keystore` files).

---

## Project Structure

```text
.
├── Source-Code/        # Flutter app (lib/, android/, web/, test/, pubspec.yaml)
├── apk/                # Destination for compiled release APK / AAB
├── assets/screenshots/ # App screenshots
├── .agents/            # Commit progression changelog builder skill
├── setup/              # Workflow instructions & scripts
├── CHANGELOG.md        # Full two-commit progression history
└── README.md           # Project overview & release guide
```

---

## Changelog

View the complete commit-by-commit progression in [CHANGELOG.md](CHANGELOG.md).
