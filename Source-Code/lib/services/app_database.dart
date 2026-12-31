import '../data/skill_categories_data.dart';
import '../models/app_notification.dart';
import '../models/artisan_profile.dart';
import '../models/chat_message.dart';
import '../models/feedback_review.dart';
import '../models/learner_profile.dart';
import '../models/learning_session.dart';
import '../models/mentorship_request.dart';
import '../models/skill_category.dart';
import '../models/skill_lesson.dart';
import '../models/user_profile.dart';
import 'local_storage_service.dart';

/// Unified offline-first database facade for MarabuBridge managing user
/// accounts, artisan & learner profiles, skill details, mentorship requests,
/// lessons, sessions, reviews, messages, and notifications.
///
/// Backed by [LocalStorageService] (SharedPreferences) so the app runs cleanly
/// offline with zero external backend dependencies; swap the backing adapter
/// with SQLite/Drift or Firestore when moving to a cloud deployment.
class AppDatabase {
  const AppDatabase({
    this.storage = const LocalStorageService(),
  });

  final LocalStorageService storage;

  // --- Users & Accounts ---
  Future<UserProfile?> getUserAccount() => storage.loadUserProfile();
  Future<void> saveUserAccount(UserProfile profile) =>
      storage.saveUserProfile(profile);
  Future<bool> isSessionActive() => storage.loadIsLoggedIn();
  Future<void> setSessionActive(bool active) => storage.saveIsLoggedIn(active);

  // --- Artisan & Learner Profiles ---
  Future<ArtisanProfile?> getArtisanProfile() => storage.loadArtisanProfile();
  Future<void> saveArtisanProfile(ArtisanProfile profile) =>
      storage.saveArtisanProfile(profile);

  Future<LearnerProfile?> getLearnerProfile() => storage.loadLearnerProfile();
  Future<void> saveLearnerProfile(LearnerProfile profile) =>
      storage.saveLearnerProfile(profile);

  // --- Skill Catalog ---
  List<SkillCategory> getSkillCategories() => SkillCategoriesData.categories;

  // --- Mentorship Requests ---
  Future<List<MentorshipRequest>> getMentorshipRequests() =>
      storage.loadMentorshipRequests();
  Future<void> saveMentorshipRequests(List<MentorshipRequest> requests) =>
      storage.saveMentorshipRequests(requests);

  // --- Lessons ---
  Future<List<SkillLesson>> getLessons() => storage.loadSkillLessons();
  Future<void> saveLessons(List<SkillLesson> lessons) =>
      storage.saveSkillLessons(lessons);

  // --- Sessions, Reviews, Messages & Notifications ---
  Future<List<LearningSession>> getSessions() =>
      storage.loadLearningSessions();
  Future<void> saveSessions(List<LearningSession> sessions) =>
      storage.saveLearningSessions(sessions);

  Future<List<FeedbackReview>> getReviews() => storage.loadFeedbackReviews();
  Future<void> saveReviews(List<FeedbackReview> reviews) =>
      storage.saveFeedbackReviews(reviews);

  Future<List<ChatMessage>> getMessages() => storage.loadChatMessages();
  Future<void> saveMessages(List<ChatMessage> messages) =>
      storage.saveChatMessages(messages);

  Future<List<AppNotification>> getNotifications() =>
      storage.loadNotifications();
  Future<void> saveNotifications(List<AppNotification> items) =>
      storage.saveNotifications(items);

  /// Returns a quick count snapshot across all stored collections.
  Future<Map<String, int>> getCollectionCounts() async {
    final user = await getUserAccount();
    final artisan = await getArtisanProfile();
    final learner = await getLearnerProfile();
    final requests = await getMentorshipRequests();
    final lessons = await getLessons();
    final sessions = await getSessions();
    final reviews = await getReviews();
    final messages = await getMessages();
    final notifications = await getNotifications();

    return {
      'users': user == null ? 0 : 1,
      'artisan_profiles': artisan == null ? 0 : 1,
      'learner_profiles': learner == null ? 0 : 1,
      'skills': getSkillCategories().length,
      'mentorship_requests': requests.length,
      'lessons': lessons.length,
      'sessions': sessions.length,
      'reviews': reviews.length,
      'messages': messages.length,
      'notifications': notifications.length,
    };
  }
}
