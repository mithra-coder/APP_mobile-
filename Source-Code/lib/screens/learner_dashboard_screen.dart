import 'package:material_ui/material_ui.dart';

import '../data/heritage_catalog.dart';
import '../models/bridge_item.dart';
import '../models/learner_profile.dart';
import '../models/user_profile.dart';
import '../theme/app_theme.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';
import 'feedback_screen.dart';
import 'hands_on_activities_screen.dart';
import 'heritage_library_screen.dart';
import 'learner_profile_screen.dart';
import 'learning_section_screen.dart';
import 'mentorship_requests_screen.dart';
import 'messaging_screen.dart';
import 'notifications_screen.dart';
import 'progress_tracker_screen.dart';
import 'session_booking_screen.dart';
import 'skill_browsing_screen.dart';

/// Dedicated dashboard for registered Learners with profile details,
/// learning progress, navigation menu, and theme shortcuts.
class LearnerDashboardScreen extends StatelessWidget {
  const LearnerDashboardScreen({
    super.key,
    required this.profile,
    required this.savedCount,
    required this.featuredItem,
    required this.isFeaturedSaved,
    required this.onExplore,
    required this.onSelectCategory,
    required this.onOpenSaved,
    required this.onOpenAccount,
    required this.onToggleSave,
    required this.onLogout,
    this.learnerProfile,
    this.onLearnerProfileSaved,
  });

  final UserProfile profile;
  final int savedCount;
  final BridgeItem featuredItem;
  final bool isFeaturedSaved;
  final VoidCallback onExplore;
  final ValueChanged<String> onSelectCategory;
  final VoidCallback onOpenSaved;
  final VoidCallback onOpenAccount;
  final ValueChanged<BridgeItem> onToggleSave;
  final VoidCallback onLogout;
  final LearnerProfile? learnerProfile;
  final ValueChanged<LearnerProfile>? onLearnerProfileSaved;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        children: [
          Row(
            children: [
              const MandalaBadge(size: 46),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Learner Hub', style: theme.textTheme.headlineMedium),
                    Text(
                      'Welcome back, ${profile.name}',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colors.tertiary,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Notifications',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const NotificationsScreen(),
                    ),
                  );
                },
                icon: Icon(Icons.notifications_outlined, color: colors.primary),
              ),
              IconButton(
                tooltip: 'Log out',
                onPressed: onLogout,
                icon: Icon(Icons.logout, color: colors.primary),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    colors.tertiary,
                    AppTheme.terracotta,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: KolamBackdrop(
                patternColor: const Color(0xFFFFE7C2),
                opacity: 0.14,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF3D6).withValues(alpha: 0.24),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Text(
                          'LEARNER PROFILE',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: const Color(0xFFFFF3D6),
                            letterSpacing: 0.9,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        profile.name,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: const Color(0xFFFFFAF2),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        profile.email,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFFF7EADA),
                        ),
                      ),
                      Text(
                        profile.phone,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFFF7EADA),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: HeritageCard(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${HeritageCatalog.items.length}',
                        style: theme.textTheme.headlineSmall,
                      ),
                      Text('Skills Available', style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: HeritageCard(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('$savedCount', style: theme.textTheme.headlineSmall),
                      Text('Saved Stories', style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const TempleBorderDivider(verticalPadding: 18),
          if (learnerProfile != null) ...[
            HeritageCard(
              borderColor: colors.tertiary.withValues(alpha: 0.5),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Learning Profile', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 6),
                  Text(
                    '${learnerProfile!.location} · ${learnerProfile!.preferredLanguage}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    learnerProfile!.learningGoals,
                    style: theme.textTheme.bodyMedium,
                  ),
                  if (learnerProfile!.preferredSkills.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: learnerProfile!.preferredSkills
                          .map((skill) => Chip(label: Text(skill)))
                          .toList(),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 14),
          ],
          Text('Continue Learning', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          HeritageCard(
            borderColor: colors.secondary.withValues(alpha: 0.55),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      featuredItem.category.toUpperCase(),
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colors.primary,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      tooltip: isFeaturedSaved ? 'Remove bookmark' : 'Save story',
                      onPressed: () => onToggleSave(featuredItem),
                      icon: Icon(
                        isFeaturedSaved ? Icons.bookmark : Icons.bookmark_outline,
                        color: colors.primary,
                      ),
                    ),
                  ],
                ),
                Text(featuredItem.title, style: theme.textTheme.titleLarge),
                const SizedBox(height: 6),
                Text(featuredItem.summary, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text('Learner Menu', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: HeritageCatalog.categories.map((category) {
              return ActionChip(
                label: Text(category),
                onPressed: () => onSelectCategory(category),
              );
            }).toList(),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => LearnerProfileScreen(
                    initialProfile: learnerProfile,
                    defaultName: profile.name,
                    onSaved: onLearnerProfileSaved ?? (_) {},
                  ),
                ),
              );
            },
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.badge_outlined, color: colors.tertiary),
              title: Text(
                learnerProfile == null
                    ? 'Create Learner Profile'
                    : 'Edit Learner Profile',
              ),
              subtitle: const Text('Interests, preferred skills & learning goals'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const SkillBrowsingScreen(),
                ),
              );
            },
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.auto_stories_outlined, color: colors.primary),
              title: const Text('Browse Traditional Skills'),
              subtitle: const Text('Explore crafts with visuals & artisan details'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      const MentorshipRequestsScreen(isArtisanView: false),
                ),
              );
            },
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.handshake_outlined, color: colors.secondary),
              title: const Text('Track Mentorship Requests'),
              subtitle: const Text('Check Pending, Accepted, or Rejected status'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const LearningSectionScreen(canUpload: false),
                ),
              );
            },
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.menu_book_outlined, color: colors.primary),
              title: const Text('Traditional Skill Lessons'),
              subtitle: const Text('Watch guides & lessons uploaded by artisans'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const HandsOnActivitiesScreen(),
                ),
              );
            },
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.handyman_outlined, color: colors.tertiary),
              title: const Text('Hands-On Activities'),
              subtitle: const Text('Materials checklist & step-by-step guides'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const ProgressTrackerScreen(),
                ),
              );
            },
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.trending_up_outlined, color: colors.tertiary),
              title: const Text('Learning Progress'),
              subtitle: const Text('Completed lessons & ongoing activities'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => MessagingScreen(
                    currentUserName: profile.name,
                    currentUserRole: profile.role.label,
                  ),
                ),
              );
            },
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.chat_outlined, color: colors.primary),
              title: const Text('Messages'),
              subtitle: const Text('Chat with artisans about lessons & mentorship'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const SessionBookingScreen(),
                ),
              );
            },
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.event_available_outlined, color: colors.secondary),
              title: const Text('Book Learning Session'),
              subtitle: const Text('Pick available dates & preferred time slots'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const FeedbackScreen(),
                ),
              );
            },
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.star_outline, color: colors.secondary),
              title: const Text('Ratings & Feedback'),
              subtitle: const Text('Review artisans, sessions & experiences'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const HeritageLibraryScreen(),
                ),
              );
            },
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.library_books_outlined, color: colors.primary),
              title: const Text('Heritage Library'),
              subtitle: const Text('Techniques, history & preservation articles'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: onExplore,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.explore_outlined, color: colors.tertiary),
              title: const Text('Explore All Skills'),
              subtitle: const Text('Filter traditions, crafts, and festivals'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: onOpenSaved,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.bookmark_outline, color: colors.primary),
              title: const Text('My Saved Collection'),
              subtitle: Text('$savedCount saved offline items'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          ),
          const SizedBox(height: 10),
          HeritageCard(
            onTap: onOpenAccount,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.settings_outlined),
              title: Text('Account & Appearance'),
              subtitle: Text('Switch theme mode or manage session'),
              trailing: Icon(Icons.arrow_forward),
            ),
          ),
        ],
      ),
    );
  }
}
