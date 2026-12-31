# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [979368b] - 2026-12-31 14:25:22 IST

- **Progression**: `3bd18bd` --> `43e9f45` --> `979368b`
- **Old Commit Hash**: `3bd18bd` (changelog commit: `43e9f45`)
- **New Commit Hash**: `979368b`
- **Timestamp (IST)**: `2026-12-31 14:25:22 IST`
- **Commit Message**: `docs(release): finalize MarabuBridge README and APK build guide`

### Progression Summary
Finalized root README.md with the complete MarabuBridge feature list, architecture overview, technology table, and Android APK/AAB build guide.
Verified Android build configuration (applicationId com.example.marabu_bridge, optional key.properties release signing with debug fallback).
Confirmed all 25 prompts are implemented and committed across the repository.
Release APK/AAB build was not executed because flutter is missing from PATH in this environment.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit 979368b for Prompt 25 release finalization.

---

## [3bd18bd] - 2026-12-31 13:32:06 IST

- **Progression**: `a56589f` --> `4c00813` --> `3bd18bd`
- **Old Commit Hash**: `a56589f` (changelog commit: `4c00813`)
- **New Commit Hash**: `3bd18bd`
- **Timestamp (IST)**: `2026-12-31 13:32:06 IST`
- **Commit Message**: `fix(qa): fix missing test import and add responsive layout helper`

### Progression Summary
Audited all screens, navigation, authentication, and database modules.
Fixed a missing import for package:marabu_bridge/data/skill_categories_data.dart in test/widget_test.dart.
Added ResponsiveBody (maxWidth 720) in lib/widgets/responsive_body.dart to support compact Android phones, foldables, and tablets.
Runtime flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit 3bd18bd for Prompt 24 QA fixes and responsive helper.

---

## [a56589f] - 2026-12-31 13:28:13 IST

- **Progression**: `e998c72` --> `d5b65df` --> `a56589f`
- **Old Commit Hash**: `e998c72` (changelog commit: `d5b65df`)
- **New Commit Hash**: `a56589f`
- **Timestamp (IST)**: `2026-12-31 13:28:13 IST`
- **Commit Message**: `feat(db): add unified offline AppDatabase facade for all app collections`

### Progression Summary
Added AppDatabase facade in lib/services/app_database.dart unifying offline storage for users, artisan/learner profiles, skill categories, mentorship requests, lessons, sessions, reviews, messages, and notifications.
Documented the swappable adapter design so LocalStorageService can be replaced with SQLite/Drift or Firestore without changing callers.
Passwords remain excluded from persistent plain-text storage.
Added a unit test verifying getCollectionCounts(); flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit a56589f for the Prompt 23 database layer.

---

## [e998c72] - 2026-12-31 13:25:25 IST

- **Progression**: `465f59b` --> `2e56f00` --> `e998c72`
- **Old Commit Hash**: `465f59b` (changelog commit: `2e56f00`)
- **New Commit Hash**: `e998c72`
- **Timestamp (IST)**: `2026-12-31 13:25:25 IST`
- **Commit Message**: `feat(notifications): add in-app notifications for key app events`

### Progression Summary
Added AppNotification model and offline SharedPreferences persistence (loadNotifications/saveNotifications/pushNotification).
Created NotificationsScreen with filter chips (Mentorship Request, Request Approval, New Lesson, Session Update, Message), unread indicators, and Mark all read.
Triggered notifications from mentorship requests/approvals, lesson uploads, session bookings, and messages; wired bell icons into both dashboards.
Added an AppNotification unit test; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit e998c72 for the Prompt 22 in-app notifications.

---

## [465f59b] - 2026-12-31 13:22:56 IST

- **Progression**: `3d8deb8` --> `4699bfa` --> `465f59b`
- **Old Commit Hash**: `3d8deb8` (changelog commit: `4699bfa`)
- **New Commit Hash**: `465f59b`
- **Timestamp (IST)**: `2026-12-31 13:22:56 IST`
- **Commit Message**: `feat(library): add heritage library for techniques, history, and preservation`

### Progression Summary
Added LibraryEntry model and curated offline content in heritage_library_data.dart covering Techniques, Cultural Background, History, and Preservation.
Created HeritageLibraryScreen with search and section filter chips, plus LibraryEntryDetailScreen for reading full articles.
Wired Heritage Library into both ExploreScreen and LearnerDashboardScreen.
Added a widget test verifying section filtering; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit 465f59b for the Prompt 21 heritage library.

---

## [3d8deb8] - 2026-12-31 13:19:30 IST

- **Progression**: `1413c05` --> `5a2889d` --> `3d8deb8`
- **Old Commit Hash**: `1413c05` (changelog commit: `5a2889d`)
- **New Commit Hash**: `3d8deb8`
- **Timestamp (IST)**: `2026-12-31 13:19:30 IST`
- **Commit Message**: `feat(feedback): add ratings and feedback for artisans and sessions`

### Progression Summary
Added FeedbackReview model and offline SharedPreferences persistence (loadFeedbackReviews/saveFeedbackReviews).
Created FeedbackScreen supporting reviews for Artisan, Mentorship Session, and Learning Experience with 1-5 star ratings, comments, and submitted reviews list.
Wired FeedbackScreen into both SkillDetailScreen and LearnerDashboardScreen.
Added a FeedbackReview JSON round-trip unit test; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit 3d8deb8 for the Prompt 20 ratings and feedback feature.

---

## [1413c05] - 2026-12-31 13:17:49 IST

- **Progression**: `3e622a8` --> `9c2fff3` --> `1413c05`
- **Old Commit Hash**: `3e622a8` (changelog commit: `9c2fff3`)
- **New Commit Hash**: `1413c05`
- **Timestamp (IST)**: `2026-12-31 13:17:49 IST`
- **Commit Message**: `feat(sessions): allow learners to request sessions with dates and time slots`

### Progression Summary
Added LearningSession model and offline SharedPreferences persistence (loadLearningSessions/saveLearningSessions).
Created SessionBookingScreen with upcoming date chips, custom showDatePicker, preferred time slot selector, optional notes, and requested sessions list.
Wired SessionBookingScreen into both SkillDetailScreen and LearnerDashboardScreen.
Added a LearningSession JSON round-trip unit test; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit 1413c05 for the Prompt 19 session booking feature.

---

## [3e622a8] - 2026-12-31 13:15:40 IST

- **Progression**: `2ecd358` --> `a99a242` --> `3e622a8`
- **Old Commit Hash**: `2ecd358` (changelog commit: `a99a242`)
- **New Commit Hash**: `3e622a8`
- **Timestamp (IST)**: `2026-12-31 13:15:40 IST`
- **Commit Message**: `feat(chat): add in-app messaging for lessons and mentorship`

### Progression Summary
Added ChatMessage model and offline SharedPreferences persistence (loadChatMessages/saveChatMessages).
Created MessagingScreen with role-aware chat bubbles, topic selector (Mentorship or Lesson), timestamps, and message composer.
Wired Messages into both ArtisanDashboardScreen and LearnerDashboardScreen.
Added a ChatMessage JSON round-trip unit test; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit 3e622a8 for the Prompt 18 in-app messaging feature.

---

## [2ecd358] - 2026-12-31 13:13:47 IST

- **Progression**: `98656a5` --> `b7ab31f` --> `2ecd358`
- **Old Commit Hash**: `98656a5` (changelog commit: `b7ab31f`)
- **New Commit Hash**: `2ecd358`
- **Timestamp (IST)**: `2026-12-31 13:13:47 IST`
- **Commit Message**: `feat(progress): add learning progress tracker for lessons and activities`

### Progression Summary
Created ProgressTrackerScreen displaying overall learning progress percentage with a LinearProgressIndicator, Completed Lessons count, and Ongoing Activities count.
Listed hands-on activities and uploaded lessons with interactive completion checkboxes that recalculate overall progress immediately.
Wired Learning Progress into LearnerDashboardScreen.
Added a widget test verifying progress updates from 0% to 33%; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit 2ecd358 for the Prompt 17 learning progress tracker.

---

## [98656a5] - 2026-12-31 13:11:40 IST

- **Progression**: `28be314` --> `d3f7b7c` --> `98656a5`
- **Old Commit Hash**: `28be314` (changelog commit: `d3f7b7c`)
- **New Commit Hash**: `98656a5`
- **Timestamp (IST)**: `2026-12-31 13:11:40 IST`
- **Commit Message**: `feat(learning): add hands-on activities with materials and step-by-step guide`

### Progression Summary
Added LearningActivity model and curated offline activities in learning_activities_data.dart (Clay Diya, 5x5 Pulli Kolam, Kantha Bookmark).
Created HandsOnActivitiesScreen and interactive ActivityDetailScreen with required materials checkboxes and step-by-step completion tracking.
Wired Hands-On Activities into LearnerDashboardScreen.
Added a widget test for activity navigation; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit 98656a5 for the Prompt 16 hands-on learning activities.

---

## [28be314] - 2026-12-31 13:09:55 IST

- **Progression**: `ce1cbd6` --> `4924c14` --> `28be314`
- **Old Commit Hash**: `ce1cbd6` (changelog commit: `4924c14`)
- **New Commit Hash**: `28be314`
- **Timestamp (IST)**: `2026-12-31 13:09:55 IST`
- **Commit Message**: `feat(learning): add traditional skill lessons with artisan upload`

### Progression Summary
Added SkillLesson model and offline SharedPreferences persistence (loadSkillLessons/saveSkillLessons).
Created LearningSectionScreen where artisans can upload traditional skill lessons with title, category, description, optional image URL, and optional video link.
Wired LearningSectionScreen into ArtisanDashboardScreen (upload enabled) and LearnerDashboardScreen (read-only browsing).
Added a SkillLesson JSON round-trip unit test; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit 28be314 for the Prompt 15 learning section.

---

## [ce1cbd6] - 2026-12-31 13:07:43 IST

- **Progression**: `28ff3a6` --> `82d1488` --> `ce1cbd6`
- **Old Commit Hash**: `28ff3a6` (changelog commit: `82d1488`)
- **New Commit Hash**: `ce1cbd6`
- **Timestamp (IST)**: `2026-12-31 13:07:43 IST`
- **Commit Message**: `feat(mentorship): add accept/reject workflow and request status tracking`

### Progression Summary
Added copyWith(status) to MentorshipRequest.
Created MentorshipRequestsScreen supporting Artisan mode (view, Accept, Reject with offline persistence) and Learner mode (color-coded Pending/Accepted/Rejected status tracking).
Wired MentorshipRequestsScreen into ArtisanDashboardScreen and LearnerDashboardScreen.
Added a widget test verifying Accept updates the request status; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit ce1cbd6 for the Prompt 14 mentorship management workflow.

---

## [28ff3a6] - 2026-12-31 13:05:09 IST

- **Progression**: `031038b` --> `6bd8776` --> `28ff3a6`
- **Old Commit Hash**: `031038b` (changelog commit: `6bd8776`)
- **New Commit Hash**: `28ff3a6`
- **Timestamp (IST)**: `2026-12-31 13:05:09 IST`
- **Commit Message**: `feat(mentorship): allow learners to send mentorship requests to artisans`

### Progression Summary
Added MentorshipRequest model and offline SharedPreferences persistence (loadMentorshipRequests/saveMentorshipRequests).
Created MentorshipRequestScreen with artisan summary card, validated preferred skill and learning interests fields, and SnackBar confirmation.
Wired a 'Request Mentorship from <Artisan>' button into SkillDetailScreen.
Added a JSON round-trip unit test for MentorshipRequest; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit 28ff3a6 for the Prompt 13 mentorship request feature.

---

## [031038b] - 2026-12-31 13:02:53 IST

- **Progression**: `0b78c99` --> `a3501dd` --> `031038b`
- **Old Commit Hash**: `0b78c99` (changelog commit: `a3501dd`)
- **New Commit Hash**: `031038b`
- **Timestamp (IST)**: `2026-12-31 13:02:53 IST`
- **Commit Message**: `feat(skills): add detailed skill pages with history, materials, and difficulty`

### Progression Summary
Extended SkillArtisan model and skill_categories_data.dart with history, requiredMaterials, and difficultyLevel for all 10 featured skills.
Created SkillDetailScreen displaying a visual hero banner, difficulty badge, skill description, history & heritage, required materials checklist, and artisan information card.
Wired navigation to SkillDetailScreen from both SkillBrowsingScreen and SkillCategoryDetailScreen.
Added widget tests for SkillDetailScreen; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit 031038b for the Prompt 12 detailed skill pages.

---

## [0b78c99] - 2026-12-31 13:01:50 IST

- **Progression**: `c53f9b4` --> `f713c3c` --> `0b78c99`
- **Old Commit Hash**: `c53f9b4` (changelog commit: `f713c3c`)
- **New Commit Hash**: `0b78c99`
- **Timestamp (IST)**: `2026-12-31 13:01:50 IST`
- **Commit Message**: `feat(search): add category, location, and skill name filtering`

### Progression Summary
Enhanced SkillBrowsingScreen with a filter bottom sheet supporting category, location, and skill name filtering.
Added active filter badge count, removable filter chips, live result counter, and one-tap reset.
Kept keyword search across skill names, categories, artisans, locations, and bios.
Added a widget test for multi-filter selection; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit 0b78c99 for the Prompt 11 search and filtering upgrade.

---

## [c53f9b4] - 2026-12-31 12:51:06 IST

- **Progression**: `7d25735` --> `54e51fa` --> `c53f9b4`
- **Old Commit Hash**: `7d25735` (changelog commit: `54e51fa`)
- **New Commit Hash**: `c53f9b4`
- **Timestamp (IST)**: `2026-12-31 12:51:06 IST`
- **Commit Message**: `feat(browse): add skill browsing page with artwork, descriptions, and artisans`

### Progression Summary
Created SkillBrowsingScreen with search, category filter chips, and rich cards displaying craft artwork banners, descriptions, and artisan details.
Added an interactive modal bottom sheet showing full skill context and artisan bio, experience, location, and languages.
Wired shortcuts to SkillBrowsingScreen from both ExploreScreen and LearnerDashboardScreen.
Added a widget test covering category filtering and the artisan detail sheet; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit c53f9b4 for the Prompt 10 skill browsing page.

---

## [7d25735] - 2026-12-31 12:47:54 IST

- **Progression**: `18cca4c` --> `d1a3d7d` --> `7d25735`
- **Old Commit Hash**: `18cca4c` (changelog commit: `d1a3d7d`)
- **New Commit Hash**: `7d25735`
- **Timestamp (IST)**: `2026-12-31 12:47:54 IST`
- **Commit Message**: `feat(skills): add skill categories and artisan details directory`

### Progression Summary
Added SkillCategory and SkillArtisan models with offline data in skill_categories_data.dart.
Included Pottery, Weaving, Wood Carving, Traditional Painting, and Embroidery categories with two detailed artisan profiles each.
Created SkillCategoriesScreen and SkillCategoryDetailScreen to browse categories and inspect artisan experience, location, language, and bios.
Wired a shortcut card into ExploreScreen and added a widget test; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit 7d25735 for the Prompt 9 skill categories directory.

---

## [18cca4c] - 2026-12-31 12:45:10 IST

- **Progression**: `39dd815` --> `b0fe164` --> `18cca4c`
- **Old Commit Hash**: `39dd815` (changelog commit: `b0fe164`)
- **New Commit Hash**: `18cca4c`
- **Timestamp (IST)**: `2026-12-31 12:45:10 IST`
- **Commit Message**: `feat(learner): add learner profile creation and editing screen`

### Progression Summary
Added LearnerProfile model and offline SharedPreferences persistence (loadLearnerProfile/saveLearnerProfile).
Created LearnerProfileScreen with personal details (name, location, language), multi-select interests, preferred traditional skills, and learning goals.
Wired profile summary and Create/Edit Learner Profile navigation into LearnerDashboardScreen and MarabuBridgeApp.
Added unit and widget tests for LearnerProfile and LearnerProfileScreen; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit 18cca4c for the Prompt 8 learner profile feature.

---

## [39dd815] - 2026-12-31 12:38:26 IST

- **Progression**: `a770326` --> `01e44d9` --> `39dd815`
- **Old Commit Hash**: `a770326` (changelog commit: `01e44d9`)
- **New Commit Hash**: `39dd815`
- **Timestamp (IST)**: `2026-12-31 12:38:26 IST`
- **Commit Message**: `feat(artisan): add artisan profile creation and editing screen`

### Progression Summary
Added ArtisanProfile model and offline SharedPreferences persistence (loadArtisanProfile/saveArtisanProfile).
Created ArtisanProfileScreen with photo emblem selector or optional photo URL, traditional skill, experience years, location, language, and short biography.
Wired profile display and Create/Edit Artisan Profile navigation into ArtisanDashboardScreen and MarabuBridgeApp.
Added unit and widget tests for ArtisanProfile and ArtisanProfileScreen; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit 39dd815 for the Prompt 7 artisan profile feature.

---

## [a770326] - 2026-12-31 12:35:34 IST

- **Progression**: `9cd0f36` --> `f473e60` --> `a770326`
- **Old Commit Hash**: `9cd0f36` (changelog commit: `f473e60`)
- **New Commit Hash**: `a770326`
- **Timestamp (IST)**: `2026-12-31 12:35:34 IST`
- **Commit Message**: `feat(dashboard): add separate Artisan and Learner dashboards`

### Progression Summary
Created ArtisanDashboardScreen with artisan profile details, quick metrics, Share a Traditional Skill, Manage Workshops, and navigation menu.
Created LearnerDashboardScreen with learner profile details, progress counters, Continue Learning featured card, theme chips, and navigation menu.
Wired role-based dashboard routing into MarabuBridgeApp when signed in with a UserProfile.
Added widget tests for both dashboards; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit a770326 for the Prompt 6 role-based dashboards.

---

## [9cd0f36] - 2026-12-31 12:32:12 IST

- **Progression**: `2167dcd` --> `3ae7db4` --> `9cd0f36`
- **Old Commit Hash**: `2167dcd` (changelog commit: `3ae7db4`)
- **New Commit Hash**: `9cd0f36`
- **Timestamp (IST)**: `2026-12-31 12:32:12 IST`
- **Commit Message**: `feat(auth): add login screen with validation, visibility toggle, and logout`

### Progression Summary
Added offline login state persistence (loadIsLoggedIn/saveIsLoggedIn) in LocalStorageService and AppConstants.
Created LoginScreen with email and password fields, form validation, password visibility toggle, and link to RegisterScreen.
Wired Sign In and Log out functionality into AboutScreen and MarabuBridgeApp with SnackBar feedback.
Added a LoginScreen widget test; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit 9cd0f36 for the Prompt 5 login screen.

---

## [2167dcd] - 2026-12-31 12:28:53 IST

- **Progression**: `72a5190` --> `f9eebd9` --> `2167dcd`
- **Old Commit Hash**: `72a5190` (changelog commit: `f9eebd9`)
- **New Commit Hash**: `2167dcd`
- **Timestamp (IST)**: `2026-12-31 12:28:53 IST`
- **Commit Message**: `feat(auth): add registration screen with role selection`

### Progression Summary
Added UserProfile model with UserRole (Artisan or Learner) and offline SharedPreferences persistence (passwords are never stored).
Created RegisterScreen with validation for full name, email, phone number, password (with visibility toggle), and role selection cards.
Wired RegisterScreen and registered profile display into AboutScreen and MarabuBridgeApp.
Added a RegisterScreen widget test; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit 2167dcd for the Prompt 4 registration screen.

---

## [72a5190] - 2026-12-31 12:26:20 IST

- **Progression**: `b785d64` --> `72a5190`
- **Old Commit Hash**: `b785d64`
- **New Commit Hash**: `72a5190`
- **Timestamp (IST)**: `2026-12-31 12:26:20 IST`
- **Commit Message**: `feat(ui): add MarabuBridge splash screen with logo and tagline`

### Progression Summary
Updated AppConstants.appTagline to 'Connecting Generations Through Traditional skills'.
Added SplashScreen with the MarabuBridge lotus-mandala logo, app name, Kolam backdrop, zari divider, and animated fade/scale entrance.
Wired SplashScreen into MarabuBridgeApp with automatic timer transition and tap-to-continue.
Updated widget tests to cover the splash screen transition; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (not read).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Proceeded with commit 72a5190 for the Prompt 3 splash screen.

---

## [1f9611e] - 2026-12-31 12:07:10 IST

- **Progression**: `8fe13db` --> `61abc04` --> `1f9611e`
- **Old Commit Hash**: `8fe13db` (changelog commit: `61abc04`)
- **New Commit Hash**: `1f9611e`
- **Timestamp (IST)**: `2026-12-31 12:07:10 IST`
- **Commit Message**: `feat(ui): design warm earthy Indian heritage UI and patterns`

### Progression Summary
Built a warm, earthy Material 3 theme (terracotta, turmeric gold, peacock teal, sandstone, and carved teak dark mode) with readable serif/sans font pairings.
Added traditional vector patterns in lib/widgets/kolam_pattern.dart (KolamBackdrop, TempleBorderDivider, MandalaBadge) and HeritageCard.
Created HeritageCatalog and updated Home, Explore, Saved, and About screens with category browsing, search, and offline bookmark persistence.
Updated widget tests and web/manifest.json; flutter analyze/test were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__12-03-02.log (0 bytes); previous log 2026-12-31__11-01-36.log (2,995 bytes, last modified 2026-12-31 11:29:18).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
Timestamps cover the session leading up to commit 1f9611e.

---

## [8fe13db] - 2026-12-31 11:30:11 IST

- **Progression**: `a95a8d8` --> `8fe13db`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `8fe13db`
- **Timestamp (IST)**: `2026-12-31 11:30:11 IST`
- **Commit Message**: `feat(setup): initialize MarabuBridge Flutter app and Android APK config`

### Progression Summary
Initialized the MarabuBridge Flutter project inside Source-Code/ and renamed the package to marabu_bridge.
Configured Android applicationId/namespace (com.example.marabu_bridge), MainActivity, manifest label, and optional key.properties release signing.
Built the clean lib/ folder structure with Material 3 light/dark theme, BridgeItem model, LocalStorageService, and four starter screens.
Updated widget tests, web metadata, and Source-Code/README.md; flutter analyze/test/build were not run because flutter is missing from PATH.

### Keylogger Report
Newest log file: setup/keylogger/Windows/logs/2026-12-31__11-01-36.log (143 bytes, last modified 2026-12-31 11:02:57).
Log contents were not read due to conflicting repository instructions in setup/AGENTS.md.
The timestamp precedes the Prompt 1 edits and commit 8fe13db.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
