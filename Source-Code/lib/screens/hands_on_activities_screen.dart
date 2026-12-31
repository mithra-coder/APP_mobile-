import 'package:material_ui/material_ui.dart';

import '../data/learning_activities_data.dart';
import '../models/learning_activity.dart';
import '../theme/app_theme.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';

/// Directory of hands-on learning activities for learners.
class HandsOnActivitiesScreen extends StatelessWidget {
  const HandsOnActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Hands-On Activities')),
      body: KolamBackdrop(
        opacity: 0.04,
        child: ListView.separated(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          itemCount: LearningActivitiesData.activities.length,
          separatorBuilder: (_, _) => const SizedBox(height: 14),
          itemBuilder: (context, index) {
            final activity = LearningActivitiesData.activities[index];
            return HeritageCard(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ActivityDetailScreen(activity: activity),
                  ),
                );
              },
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: colors.secondary.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          activity.category.toUpperCase(),
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        activity.duration,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(activity.title, style: theme.textTheme.titleLarge),
                  const SizedBox(height: 6),
                  Text(activity.summary, style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Text(
                        '${activity.difficulty} · ${activity.steps.length} steps',
                        style: theme.textTheme.labelMedium,
                      ),
                      const Spacer(),
                      Icon(
                        Icons.arrow_forward,
                        size: 18,
                        color: colors.onSurfaceVariant,
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Interactive detail page with instructions, materials checklist, and
/// step-by-step guidance for a hands-on activity.
class ActivityDetailScreen extends StatefulWidget {
  const ActivityDetailScreen({
    super.key,
    required this.activity,
  });

  final LearningActivity activity;

  @override
  State<ActivityDetailScreen> createState() => _ActivityDetailScreenState();
}

class _ActivityDetailScreenState extends State<ActivityDetailScreen> {
  final Set<int> _checkedMaterials = {};
  final Set<int> _completedSteps = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final activity = widget.activity;

    return Scaffold(
      appBar: AppBar(title: Text(activity.title)),
      body: KolamBackdrop(
        opacity: 0.04,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.deepTerracotta, AppTheme.peacockTeal],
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
                          '${activity.category.toUpperCase()} · ${activity.difficulty.toUpperCase()} · ${activity.duration.toUpperCase()}',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: const Color(0xFFFFF3D6),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          activity.title,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: const Color(0xFFFFFAF2),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          activity.summary,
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
            const TempleBorderDivider(verticalPadding: 16),
            Text('Required Materials', style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            HeritageCard(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Column(
                children: List.generate(activity.requiredMaterials.length, (i) {
                  final checked = _checkedMaterials.contains(i);
                  return CheckboxListTile(
                    value: checked,
                    onChanged: (value) {
                      setState(() {
                        if (value ?? false) {
                          _checkedMaterials.add(i);
                        } else {
                          _checkedMaterials.remove(i);
                        }
                      });
                    },
                    title: Text(
                      activity.requiredMaterials[i],
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurface,
                        decoration: checked
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    controlAffinity: ListTileControlAffinity.leading,
                  );
                }),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Text('Step-by-Step Guidance', style: theme.textTheme.titleLarge),
                const Spacer(),
                Text(
                  '${_completedSteps.length}/${activity.steps.length} done',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...List.generate(activity.steps.length, (i) {
              final done = _completedSteps.contains(i);
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: HeritageCard(
                  onTap: () {
                    setState(() {
                      if (done) {
                        _completedSteps.remove(i);
                      } else {
                        _completedSteps.add(i);
                      }
                    });
                  },
                  borderColor: done
                      ? colors.tertiary.withValues(alpha: 0.65)
                      : colors.outline,
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 15,
                        backgroundColor: done
                            ? colors.tertiary
                            : colors.primary.withValues(alpha: 0.14),
                        child: done
                            ? Icon(Icons.check,
                                size: 16, color: colors.onTertiary)
                            : Text(
                                '${i + 1}',
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: colors.primary,
                                ),
                              ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          activity.steps[i],
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                      ),
                    ],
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
