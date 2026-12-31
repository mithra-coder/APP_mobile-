import 'package:material_ui/material_ui.dart';

import '../data/learning_activities_data.dart';
import '../models/skill_lesson.dart';
import '../services/local_storage_service.dart';
import '../theme/app_theme.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';

/// Progress tracker displaying completed lessons, ongoing activities,
/// and overall learning progress.
class ProgressTrackerScreen extends StatefulWidget {
  const ProgressTrackerScreen({
    super.key,
    this.storageService = const LocalStorageService(),
  });

  final LocalStorageService storageService;

  @override
  State<ProgressTrackerScreen> createState() => _ProgressTrackerScreenState();
}

class _ProgressTrackerScreenState extends State<ProgressTrackerScreen> {
  List<SkillLesson> _lessons = const [];
  final Set<String> _completedLessonIds = {};
  final Set<String> _completedActivityIds = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final loaded = await widget.storageService.loadSkillLessons();
    if (!mounted) {
      return;
    }
    setState(() {
      _lessons = loaded;
      _loading = false;
    });
  }

  int get _totalItems =>
      _lessons.length + LearningActivitiesData.activities.length;

  int get _completedTotal =>
      _completedLessonIds.length + _completedActivityIds.length;

  double get _overallProgress =>
      _totalItems == 0 ? 0.0 : _completedTotal / _totalItems;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final activities = LearningActivitiesData.activities;
    final percent = (_overallProgress * 100).round();

    return Scaffold(
      appBar: AppBar(title: const Text('Learning Progress')),
      body: KolamBackdrop(
        opacity: 0.04,
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: DecoratedBox(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppTheme.deepTerracotta,
                            AppTheme.peacockTeal,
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
                              Text(
                                'OVERALL LEARNING PROGRESS',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: const Color(0xFFFFF3D6),
                                  letterSpacing: 0.9,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '$percent% Complete',
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  color: const Color(0xFFFFFAF2),
                                ),
                              ),
                              const SizedBox(height: 12),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: LinearProgressIndicator(
                                  value: _overallProgress,
                                  minHeight: 10,
                                  backgroundColor: const Color(0xFFFFFAF2)
                                      .withValues(alpha: 0.24),
                                  valueColor: const AlwaysStoppedAnimation(
                                    AppTheme.darkTurmeric,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '$_completedTotal of $_totalItems items completed',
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
                                '${_completedLessonIds.length}',
                                style: theme.textTheme.headlineSmall,
                              ),
                              Text(
                                'Completed Lessons',
                                style: theme.textTheme.bodyMedium,
                              ),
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
                              Text(
                                '${activities.length - _completedActivityIds.length}',
                                style: theme.textTheme.headlineSmall,
                              ),
                              Text(
                                'Ongoing Activities',
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const TempleBorderDivider(verticalPadding: 18),
                  Text('Ongoing Activities', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 10),
                  ...activities.map((activity) {
                    final done = _completedActivityIds.contains(activity.id);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: HeritageCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        child: CheckboxListTile(
                          value: done,
                          onChanged: (value) {
                            setState(() {
                              if (value ?? false) {
                                _completedActivityIds.add(activity.id);
                              } else {
                                _completedActivityIds.remove(activity.id);
                              }
                            });
                          },
                          title: Text(
                            activity.title,
                            style: theme.textTheme.titleMedium,
                          ),
                          subtitle: Text(
                            '${activity.category} · ${activity.duration}',
                            style: theme.textTheme.bodyMedium,
                          ),
                          secondary: Icon(
                            done
                                ? Icons.check_circle
                                : Icons.timelapse_outlined,
                            color: done ? colors.tertiary : colors.secondary,
                          ),
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 16),
                  Text('Uploaded Lessons', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 10),
                  if (_lessons.isEmpty)
                    HeritageCard(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'No uploaded lessons yet. Lessons shared by artisans will appear here to track.',
                        style: theme.textTheme.bodyMedium,
                      ),
                    )
                  else
                    ..._lessons.map((lesson) {
                      final done = _completedLessonIds.contains(lesson.id);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: HeritageCard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: CheckboxListTile(
                            value: done,
                            onChanged: (value) {
                              setState(() {
                                if (value ?? false) {
                                  _completedLessonIds.add(lesson.id);
                                } else {
                                  _completedLessonIds.remove(lesson.id);
                                }
                              });
                            },
                            title: Text(
                              lesson.title,
                              style: theme.textTheme.titleMedium,
                            ),
                            subtitle: Text(
                              '${lesson.category} · By ${lesson.authorName}',
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                        ),
                      );
                    }),
                ],
              ),
      ),
    );
  }
}
