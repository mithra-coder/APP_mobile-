import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:marabu_bridge/app.dart';
import 'package:marabu_bridge/core/app_constants.dart';
import 'package:marabu_bridge/data/heritage_catalog.dart';
import 'package:marabu_bridge/data/skill_categories_data.dart';
import 'package:marabu_bridge/models/app_notification.dart';
import 'package:marabu_bridge/models/artisan_profile.dart';
import 'package:marabu_bridge/models/bridge_item.dart';
import 'package:marabu_bridge/models/chat_message.dart';
import 'package:marabu_bridge/models/feedback_review.dart';
import 'package:marabu_bridge/models/learner_profile.dart';
import 'package:marabu_bridge/models/learning_session.dart';
import 'package:marabu_bridge/models/mentorship_request.dart';
import 'package:marabu_bridge/models/skill_lesson.dart';
import 'package:marabu_bridge/models/user_profile.dart';
import 'package:marabu_bridge/screens/artisan_dashboard_screen.dart';
import 'package:marabu_bridge/screens/artisan_profile_screen.dart';
import 'package:marabu_bridge/screens/hands_on_activities_screen.dart';
import 'package:marabu_bridge/screens/heritage_library_screen.dart';
import 'package:marabu_bridge/screens/learner_dashboard_screen.dart';
import 'package:marabu_bridge/screens/learner_profile_screen.dart';
import 'package:marabu_bridge/screens/login_screen.dart';
import 'package:marabu_bridge/screens/mentorship_requests_screen.dart';
import 'package:marabu_bridge/screens/progress_tracker_screen.dart';
import 'package:marabu_bridge/screens/register_screen.dart';
import 'package:marabu_bridge/screens/skill_browsing_screen.dart';
import 'package:marabu_bridge/screens/skill_categories_screen.dart';
import 'package:marabu_bridge/screens/skill_detail_screen.dart';
import 'package:marabu_bridge/services/app_database.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Splash screen shows logo, name, and tagline then opens app',
      (tester) async {
    await tester.pumpWidget(const MarabuBridgeApp());
    await tester.pump();

    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text(AppConstants.appTagline), findsOneWidget);

    await tester.tap(find.text(AppConstants.appName));
    await tester.pumpAndSettle();

    expect(find.text('Vanakkam · Namaste'), findsOneWidget);
    expect(find.text('Browse by Theme'), findsOneWidget);
  });

  testWidgets('MarabuBridge heritage shell renders navigation and greeting',
      (tester) async {
    await tester.pumpWidget(const MarabuBridgeApp(showSplash: false));
    await tester.pumpAndSettle();

    expect(find.text('MarabuBridge'), findsWidgets);
    expect(find.text('Vanakkam · Namaste'), findsOneWidget);
    expect(find.text('Browse by Theme'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
  });

  testWidgets('Exploring, filtering, and bookmarking updates Saved tab',
      (tester) async {
    await tester.pumpWidget(const MarabuBridgeApp(showSplash: false));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    expect(find.text('Kolam & Rangoli'), findsOneWidget);

    await tester.tap(find.text('Crafts'));
    await tester.pumpAndSettle();

    expect(find.text('Kanchipuram Silk Weaves'), findsOneWidget);
    expect(find.text('Kolam & Rangoli'), findsNothing);

    await tester.tap(find.byTooltip('Save story').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();

    expect(find.text('Kanchipuram Silk Weaves'), findsOneWidget);
  });

  test('BridgeItem JSON list round-trip', () {
    final item = BridgeItem(
      id: 'item-1',
      title: 'Sample Entry',
      category: 'Heritage',
      summary: 'Offline serialization check',
      createdAt: DateTime.utc(2026, 12, 31),
    );

    final encoded = BridgeItem.encodeList([item]);
    final decoded = BridgeItem.decodeList(encoded);

    expect(decoded, hasLength(1));
    expect(decoded.first.id, item.id);
    expect(decoded.first.title, item.title);
    expect(decoded.first.category, item.category);
    expect(decoded.first.summary, item.summary);
    expect(decoded.first.createdAt, item.createdAt);
  });

  testWidgets('RegisterScreen validates inputs and submits selected role',
      (tester) async {
    UserProfile? registered;
    await tester.pumpWidget(
      MaterialApp(
        home: RegisterScreen(
          onRegistered: (profile) => registered = profile,
        ),
      ),
    );

    await tester.tap(find.text('Artisan'));
    await tester.pump();
    expect(find.text('Register as Artisan'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Meera Devi');
    await tester.enterText(find.byType(TextFormField).at(1), 'meera@example.com');
    await tester.enterText(find.byType(TextFormField).at(2), '9876543210');
    await tester.enterText(find.byType(TextFormField).at(3), 'secret123');

    await tester.tap(find.text('Register as Artisan'));
    await tester.pumpAndSettle();

    expect(registered, isNotNull);
    expect(registered!.name, 'Meera Devi');
    expect(registered!.email, 'meera@example.com');
    expect(registered!.phone, '9876543210');
    expect(registered!.role, UserRole.artisan);
  });

  testWidgets('LoginScreen validates inputs, toggles password, and signs in',
      (tester) async {
    String? signedInEmail;
    await tester.pumpWidget(
      MaterialApp(
        home: LoginScreen(
          onLoggedIn: (email) => signedInEmail = email,
          onRegistered: (_) {},
        ),
      ),
    );

    await tester.tap(find.text('Sign In').last);
    await tester.pump();
    expect(find.text('Please enter a valid email address'), findsOneWidget);

    await tester.tap(find.byTooltip('Show password'));
    await tester.pump();
    expect(find.byTooltip('Hide password'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'user@example.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'secret123');
    await tester.tap(find.text('Sign In').last);
    await tester.pumpAndSettle();

    expect(signedInEmail, 'user@example.com');
  });

  testWidgets('ArtisanDashboardScreen renders profile details and menu',
      (tester) async {
    final profile = UserProfile(
      name: 'Kala Devi',
      email: 'kala@example.com',
      phone: '9876543210',
      role: UserRole.artisan,
      createdAt: DateTime.utc(2026, 12, 31),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ArtisanDashboardScreen(
            profile: profile,
            savedCount: 2,
            onExplore: () {},
            onOpenSaved: () {},
            onOpenAccount: () {},
            onLogout: () {},
          ),
        ),
      ),
    );

    expect(find.text('Artisan Studio'), findsOneWidget);
    expect(find.text('ARTISAN PROFILE'), findsOneWidget);
    expect(find.text('Kala Devi'), findsOneWidget);
    expect(find.text('Share a Traditional Skill'), findsOneWidget);
    expect(find.text('Manage Workshops'), findsOneWidget);
  });

  testWidgets('LearnerDashboardScreen renders profile details and menu',
      (tester) async {
    final profile = UserProfile(
      name: 'Arun Kumar',
      email: 'arun@example.com',
      phone: '9123456789',
      role: UserRole.learner,
      createdAt: DateTime.utc(2026, 12, 31),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LearnerDashboardScreen(
            profile: profile,
            savedCount: 1,
            featuredItem: HeritageCatalog.items.first,
            isFeaturedSaved: false,
            onExplore: () {},
            onSelectCategory: (_) {},
            onOpenSaved: () {},
            onOpenAccount: () {},
            onToggleSave: (_) {},
            onLogout: () {},
          ),
        ),
      ),
    );

    expect(find.text('Learner Hub'), findsOneWidget);
    expect(find.text('LEARNER PROFILE'), findsOneWidget);
    expect(find.text('Arun Kumar'), findsOneWidget);
    expect(find.text('Continue Learning'), findsOneWidget);
    expect(find.text('Explore All Skills'), findsOneWidget);
  });

  test('ArtisanProfile JSON round-trip', () {
    final profile = ArtisanProfile(
      photoSource: 'preset:weaver',
      traditionalSkill: 'Kanchipuram Silk Weaving',
      experienceYears: 14,
      location: 'Kanchipuram, Tamil Nadu',
      language: 'Tamil',
      bio: 'Third-generation weaver specializing in traditional temple borders.',
      updatedAt: DateTime.utc(2026, 12, 31),
    );

    final decoded = ArtisanProfile.decode(profile.encode());
    expect(decoded, isNotNull);
    expect(decoded!.traditionalSkill, profile.traditionalSkill);
    expect(decoded.experienceYears, 14);
    expect(decoded.location, 'Kanchipuram, Tamil Nadu');
    expect(decoded.language, 'Tamil');
    expect(decoded.photoSource, 'preset:weaver');
  });

  testWidgets('ArtisanProfileScreen validates and saves artisan details',
      (tester) async {
    ArtisanProfile? saved;
    await tester.pumpWidget(
      MaterialApp(
        home: ArtisanProfileScreen(
          onSaved: (profile) => saved = profile,
        ),
      ),
    );

    await tester.tap(find.text('Weaver'));
    await tester.pump();

    await tester.enterText(
      find.byType(TextFormField).at(1),
      'Tanjore Painting',
    );
    await tester.enterText(find.byType(TextFormField).at(2), '10');
    await tester.enterText(find.byType(TextFormField).at(3), 'Thanjavur');
    await tester.enterText(find.byType(TextFormField).at(4), 'Tamil, English');
    await tester.enterText(
      find.byType(TextFormField).at(5),
      'Creating classical Tanjore paintings with natural pigments.',
    );

    await tester.tap(find.text('Save Artisan Profile'));
    await tester.pumpAndSettle();

    expect(saved, isNotNull);
    expect(saved!.traditionalSkill, 'Tanjore Painting');
    expect(saved!.experienceYears, 10);
    expect(saved!.location, 'Thanjavur');
    expect(saved!.language, 'Tamil, English');
    expect(saved!.photoSource, 'preset:weaver');
  });

  test('LearnerProfile JSON round-trip', () {
    final profile = LearnerProfile(
      fullName: 'Priya Nair',
      location: 'Coimbatore',
      preferredLanguage: 'Tamil',
      interests: const ['Crafts', 'Festivals'],
      preferredSkills: const ['Kolam & Rangoli', 'Handloom Weaving'],
      learningGoals: 'Learn traditional morning kolam patterns and weaving basics.',
      updatedAt: DateTime.utc(2026, 12, 31),
    );

    final decoded = LearnerProfile.decode(profile.encode());
    expect(decoded, isNotNull);
    expect(decoded!.fullName, 'Priya Nair');
    expect(decoded.interests, ['Crafts', 'Festivals']);
    expect(decoded.preferredSkills, ['Kolam & Rangoli', 'Handloom Weaving']);
  });

  testWidgets('LearnerProfileScreen validates and saves learner details',
      (tester) async {
    LearnerProfile? saved;
    await tester.pumpWidget(
      MaterialApp(
        home: LearnerProfileScreen(
          onSaved: (profile) => saved = profile,
        ),
      ),
    );

    await tester.enterText(find.byType(TextFormField).at(0), 'Priya Nair');
    await tester.enterText(find.byType(TextFormField).at(1), 'Coimbatore');
    await tester.enterText(find.byType(TextFormField).at(2), 'Tamil');

    await tester.tap(find.text('Crafts'));
    await tester.tap(find.text('Kolam & Rangoli'));
    await tester.pump();

    await tester.enterText(
      find.byType(TextFormField).at(3),
      'Master traditional kolam designs and folk craft basics.',
    );

    await tester.tap(find.text('Save Learner Profile'));
    await tester.pumpAndSettle();

    expect(saved, isNotNull);
    expect(saved!.fullName, 'Priya Nair');
    expect(saved!.interests, contains('Crafts'));
    expect(saved!.preferredSkills, contains('Kolam & Rangoli'));
  });

  testWidgets('SkillCategoriesScreen lists categories and opens artisan details',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: SkillCategoriesScreen()),
    );

    expect(find.text('Pottery'), findsOneWidget);
    expect(find.text('Weaving'), findsOneWidget);
    expect(find.text('Wood Carving'), findsOneWidget);
    expect(find.text('Traditional Painting'), findsOneWidget);
    expect(find.text('Embroidery'), findsOneWidget);

    await tester.tap(find.text('Pottery'));
    await tester.pumpAndSettle();

    expect(find.text('Featured Artisans'), findsOneWidget);
    expect(find.text('Muthuvel Pillai'), findsOneWidget);
    expect(find.text('Rekha Kumari'), findsOneWidget);
  });

  testWidgets('SkillBrowsingScreen filters skills and opens artisan sheet',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: SkillBrowsingScreen()),
    );

    expect(find.text('Terracotta Pottery'), findsOneWidget);
    expect(find.text('Muthuvel Pillai'), findsOneWidget);

    await tester.tap(find.text('Weaving'));
    await tester.pumpAndSettle();

    expect(find.text('Kanchipuram Silk Weaving'), findsOneWidget);
    expect(find.text('Terracotta Pottery'), findsNothing);

    await tester.tap(find.text('Kanchipuram Silk Weaving'));
    await tester.pumpAndSettle();

    expect(find.text('Skill Description'), findsOneWidget);
    expect(find.text('History & Heritage'), findsOneWidget);
    expect(find.text('Required Materials'), findsOneWidget);
    expect(find.text('Artisan Information'), findsOneWidget);
    expect(find.text('Kala Devi'), findsWidgets);
  });

  testWidgets('SkillDetailScreen displays full skill details', (tester) async {
    final category = SkillCategoriesData.categories.first;
    final artisan = category.artisans.first;
    await tester.pumpWidget(
      MaterialApp(
        home: SkillDetailScreen(category: category, artisan: artisan),
      ),
    );

    expect(find.text('Difficulty: ${artisan.difficultyLevel}'), findsOneWidget);
    expect(find.text('Skill Description'), findsOneWidget);
    expect(find.text('History & Heritage'), findsOneWidget);
    expect(find.text('Required Materials'), findsOneWidget);
    expect(find.text('Artisan Information'), findsOneWidget);
  });

  testWidgets('SkillBrowsingScreen filters by location and skill name',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: SkillBrowsingScreen()),
    );

    await tester.tap(find.byTooltip('Filter by category, location, or skill'));
    await tester.pumpAndSettle();

    expect(find.text('Filter Skills & Artisans'), findsOneWidget);
    await tester.tap(find.text('Gujarat'));
    await tester.pump();
    await tester.tap(find.text('Show 1 matching result'));
    await tester.pumpAndSettle();

    expect(find.text('Kutch Mirror Embroidery'), findsOneWidget);
    expect(find.text('Terracotta Pottery'), findsNothing);
  });

  test('MentorshipRequest JSON list round-trip', () {
    final req = MentorshipRequest(
      id: 'req-1',
      artisanName: 'Muthuvel Pillai',
      categoryName: 'Pottery',
      preferredSkill: 'Terracotta Pottery',
      learningInterest: 'Learn wheel throwing and natural clay preparation.',
      createdAt: DateTime.utc(2026, 12, 31),
    );

    final encoded = MentorshipRequest.encodeList([req]);
    final decoded = MentorshipRequest.decodeList(encoded);

    expect(decoded, hasLength(1));
    expect(decoded.first.artisanName, 'Muthuvel Pillai');
    expect(decoded.first.preferredSkill, 'Terracotta Pottery');
    expect(decoded.first.status, 'Pending');
  });

  testWidgets('Artisan can accept mentorship request and status updates',
      (tester) async {
    final req = MentorshipRequest(
      id: 'req-42',
      artisanName: 'Kala Devi',
      categoryName: 'Weaving',
      preferredSkill: 'Kanchipuram Silk Weaving',
      learningInterest: 'Interested in learning korvai borders.',
      createdAt: DateTime.utc(2026, 12, 31),
    );
    SharedPreferences.setMockInitialValues({
      AppConstants.storageKeyMentorshipRequests:
          MentorshipRequest.encodeList([req]),
    });

    await tester.pumpWidget(
      const MaterialApp(
        home: MentorshipRequestsScreen(isArtisanView: true),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('PENDING'), findsOneWidget);
    await tester.tap(find.text('Accept'));
    await tester.pumpAndSettle();

    expect(find.text('ACCEPTED'), findsOneWidget);
  });

  test('SkillLesson JSON list round-trip', () {
    final lesson = SkillLesson(
      id: 'lesson-1',
      title: 'Wheel Throwing Basics',
      category: 'Pottery',
      description: 'Centering clay and shaping your first terracotta bowl.',
      imageUrl: 'https://example.com/pottery.jpg',
      videoUrl: 'https://youtube.com/watch?v=demo',
      authorName: 'Muthuvel Pillai',
      createdAt: DateTime.utc(2026, 12, 31),
    );

    final encoded = SkillLesson.encodeList([lesson]);
    final decoded = SkillLesson.decodeList(encoded);

    expect(decoded, hasLength(1));
    expect(decoded.first.title, 'Wheel Throwing Basics');
    expect(decoded.first.category, 'Pottery');
    expect(decoded.first.videoUrl, 'https://youtube.com/watch?v=demo');
  });

  testWidgets('HandsOnActivitiesScreen opens step-by-step guidance',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: HandsOnActivitiesScreen()),
    );

    expect(find.text('Hand-Pinch a Terracotta Diya'), findsOneWidget);
    await tester.tap(find.text('Hand-Pinch a Terracotta Diya'));
    await tester.pumpAndSettle();

    expect(find.text('Required Materials'), findsOneWidget);
    expect(find.text('Step-by-Step Guidance'), findsOneWidget);
  });

  testWidgets('ProgressTrackerScreen displays overall progress and updates',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: ProgressTrackerScreen()),
    );
    await tester.pumpAndSettle();

    expect(find.text('0% Complete'), findsOneWidget);
    expect(find.text('Completed Lessons'), findsOneWidget);
    expect(find.text('Ongoing Activities'), findsWidgets);

    await tester.tap(find.byType(CheckboxListTile).first);
    await tester.pump();

    expect(find.text('33% Complete'), findsOneWidget);
  });

  test('ChatMessage JSON list round-trip', () {
    final msg = ChatMessage(
      id: 'msg-1',
      senderName: 'Priya Nair',
      senderRole: 'Learner',
      topic: 'Mentorship',
      body: 'What type of clay should I use for my first diya?',
      sentAt: DateTime.utc(2026, 12, 31, 8, 30),
    );

    final encoded = ChatMessage.encodeList([msg]);
    final decoded = ChatMessage.decodeList(encoded);

    expect(decoded, hasLength(1));
    expect(decoded.first.senderName, 'Priya Nair');
    expect(decoded.first.topic, 'Mentorship');
    expect(decoded.first.body, contains('first diya'));
  });

  test('LearningSession JSON list round-trip', () {
    final session = LearningSession(
      id: 'sess-1',
      artisanName: 'Kala Devi',
      skillName: 'Kanchipuram Silk Weaving',
      dateLabel: '02 Jan 2027',
      timeSlot: '11:00 AM',
      notes: 'Beginner loom overview',
      createdAt: DateTime.utc(2026, 12, 31),
    );

    final encoded = LearningSession.encodeList([session]);
    final decoded = LearningSession.decodeList(encoded);

    expect(decoded, hasLength(1));
    expect(decoded.first.dateLabel, '02 Jan 2027');
    expect(decoded.first.timeSlot, '11:00 AM');
    expect(decoded.first.status, 'Requested');
  });

  test('FeedbackReview JSON list round-trip', () {
    final rev = FeedbackReview(
      id: 'rev-1',
      targetType: 'Artisan',
      targetName: 'Kala Devi',
      rating: 5,
      comment: 'Patient and clear explanation of korvai weaving.',
      createdAt: DateTime.utc(2026, 12, 31),
    );

    final encoded = FeedbackReview.encodeList([rev]);
    final decoded = FeedbackReview.decodeList(encoded);

    expect(decoded, hasLength(1));
    expect(decoded.first.targetName, 'Kala Devi');
    expect(decoded.first.rating, 5);
    expect(decoded.first.targetType, 'Artisan');
  });

  testWidgets('HeritageLibraryScreen filters by section and opens article',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: HeritageLibraryScreen()),
    );

    expect(find.text('The Korvai Interlocking Loom Technique'), findsOneWidget);

    await tester.tap(find.text('Preservation'));
    await tester.pumpAndSettle();

    expect(
      find.text('Documenting Endangered Oral Craft Knowledge'),
      findsOneWidget,
    );
    expect(find.text('The Korvai Interlocking Loom Technique'), findsNothing);
  });

  test('AppNotification JSON list round-trip', () {
    final item = AppNotification(
      id: 'notif-1',
      type: 'New Lesson',
      title: 'New lesson: Clay Diya',
      body: 'Pottery lesson published by Muthuvel Pillai.',
      createdAt: DateTime.utc(2026, 12, 31),
    );

    final encoded = AppNotification.encodeList([item]);
    final decoded = AppNotification.decodeList(encoded);

    expect(decoded, hasLength(1));
    expect(decoded.first.type, 'New Lesson');
    expect(decoded.first.isRead, isFalse);
    expect(decoded.first.copyWith(isRead: true).isRead, isTrue);
  });

  test('AppDatabase returns counts across all collections', () async {
    SharedPreferences.setMockInitialValues({});
    const db = AppDatabase();
    final counts = await db.getCollectionCounts();

    expect(counts['users'], 0);
    expect(counts['skills'], 5);
    expect(counts['lessons'], 0);
    expect(counts['mentorship_requests'], 0);
  });
}
