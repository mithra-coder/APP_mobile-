import 'package:shared_preferences/shared_preferences.dart';

import '../core/app_constants.dart';
import '../models/app_notification.dart';
import '../models/artisan_profile.dart';
import '../models/bridge_item.dart';
import '../models/chat_message.dart';
import '../models/feedback_review.dart';
import '../models/learner_profile.dart';
import '../models/learning_session.dart';
import '../models/mentorship_request.dart';
import '../models/skill_lesson.dart';
import '../models/user_profile.dart';

class LocalStorageService {
  const LocalStorageService();

  Future<String?> loadThemeModeName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.storageKeyThemeMode);
  }

  Future<void> saveThemeModeName(String modeName) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.storageKeyThemeMode, modeName);
  }

  Future<List<BridgeItem>> loadSavedItems() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.storageKeySavedItems);
    return BridgeItem.decodeList(raw);
  }

  Future<void> saveSavedItems(List<BridgeItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.storageKeySavedItems,
      BridgeItem.encodeList(items),
    );
  }

  Future<UserProfile?> loadUserProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.storageKeyUserProfile);
    return UserProfile.decode(raw);
  }

  Future<void> saveUserProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.storageKeyUserProfile,
      profile.encode(),
    );
  }

  Future<bool> loadIsLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(AppConstants.storageKeyIsLoggedIn) ?? false;
  }

  Future<void> saveIsLoggedIn(bool isLoggedIn) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.storageKeyIsLoggedIn, isLoggedIn);
  }

  Future<ArtisanProfile?> loadArtisanProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.storageKeyArtisanProfile);
    return ArtisanProfile.decode(raw);
  }

  Future<void> saveArtisanProfile(ArtisanProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.storageKeyArtisanProfile,
      profile.encode(),
    );
  }

  Future<LearnerProfile?> loadLearnerProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.storageKeyLearnerProfile);
    return LearnerProfile.decode(raw);
  }

  Future<void> saveLearnerProfile(LearnerProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.storageKeyLearnerProfile,
      profile.encode(),
    );
  }

  Future<List<MentorshipRequest>> loadMentorshipRequests() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.storageKeyMentorshipRequests);
    return MentorshipRequest.decodeList(raw);
  }

  Future<void> saveMentorshipRequests(List<MentorshipRequest> requests) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.storageKeyMentorshipRequests,
      MentorshipRequest.encodeList(requests),
    );
  }

  Future<List<SkillLesson>> loadSkillLessons() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.storageKeySkillLessons);
    return SkillLesson.decodeList(raw);
  }

  Future<void> saveSkillLessons(List<SkillLesson> lessons) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.storageKeySkillLessons,
      SkillLesson.encodeList(lessons),
    );
  }

  Future<List<ChatMessage>> loadChatMessages() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.storageKeyChatMessages);
    return ChatMessage.decodeList(raw);
  }

  Future<void> saveChatMessages(List<ChatMessage> messages) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.storageKeyChatMessages,
      ChatMessage.encodeList(messages),
    );
  }

  Future<List<LearningSession>> loadLearningSessions() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.storageKeyLearningSessions);
    return LearningSession.decodeList(raw);
  }

  Future<void> saveLearningSessions(List<LearningSession> sessions) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.storageKeyLearningSessions,
      LearningSession.encodeList(sessions),
    );
  }

  Future<List<FeedbackReview>> loadFeedbackReviews() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.storageKeyFeedbackReviews);
    return FeedbackReview.decodeList(raw);
  }

  Future<void> saveFeedbackReviews(List<FeedbackReview> reviews) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.storageKeyFeedbackReviews,
      FeedbackReview.encodeList(reviews),
    );
  }

  Future<List<AppNotification>> loadNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.storageKeyNotifications);
    return AppNotification.decodeList(raw);
  }

  Future<void> saveNotifications(List<AppNotification> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.storageKeyNotifications,
      AppNotification.encodeList(items),
    );
  }

  Future<void> pushNotification({
    required String type,
    required String title,
    required String body,
  }) async {
    final existing = await loadNotifications();
    final notification = AppNotification(
      id: 'notif-${DateTime.now().millisecondsSinceEpoch}',
      type: type,
      title: title,
      body: body,
      createdAt: DateTime.now().toUtc(),
    );
    await saveNotifications([notification, ...existing]);
  }
}
