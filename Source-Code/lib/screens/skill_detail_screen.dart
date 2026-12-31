import 'package:material_ui/material_ui.dart';

import '../models/skill_category.dart';
import '../theme/app_theme.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';
import 'feedback_screen.dart';
import 'mentorship_request_screen.dart';
import 'session_booking_screen.dart';

/// Detailed skill page displaying description, history, required materials,
/// difficulty level, and full artisan information.
class SkillDetailScreen extends StatelessWidget {
  const SkillDetailScreen({
    super.key,
    required this.category,
    required this.artisan,
  });

  final SkillCategory category;
  final SkillArtisan artisan;

  IconData _iconForCategory(String id) {
    switch (id) {
      case 'pottery':
        return Icons.coffee_maker_outlined;
      case 'weaving':
        return Icons.texture_outlined;
      case 'wood-carving':
        return Icons.handyman_outlined;
      case 'traditional-painting':
        return Icons.brush_outlined;
      case 'embroidery':
        return Icons.auto_awesome_outlined;
      default:
        return Icons.category_outlined;
    }
  }

  List<Color> _gradientForCategory(String id) {
    switch (id) {
      case 'pottery':
        return const [Color(0xFF7A3219), Color(0xFFB55A30)];
      case 'weaving':
        return const [Color(0xFF1F6368), Color(0xFF39858A)];
      case 'wood-carving':
        return const [Color(0xFF5D3A1A), Color(0xFF9C6635)];
      case 'traditional-painting':
        return const [Color(0xFF8C5A12), Color(0xFFC88A1E)];
      case 'embroidery':
        return const [Color(0xFF7A2840), Color(0xFFB34C63)];
      default:
        return const [AppTheme.deepTerracotta, AppTheme.terracotta];
    }
  }

  Color _difficultyColor(String level, ColorScheme colors) {
    switch (level.toLowerCase()) {
      case 'beginner':
        return colors.tertiary;
      case 'advanced':
        return colors.primary;
      default:
        return colors.secondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final gradient = _gradientForCategory(category.id);
    final difficultyTint = _difficultyColor(artisan.difficultyLevel, colors);

    return Scaffold(
      appBar: AppBar(title: Text(artisan.skill)),
      body: KolamBackdrop(
        opacity: 0.04,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: gradient,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: KolamBackdrop(
                  patternColor: const Color(0xFFFFE7C2),
                  opacity: 0.16,
                  child: Padding(
                    padding: const EdgeInsets.all(22),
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
                                color: const Color(0xFFFFFAF2)
                                    .withValues(alpha: 0.22),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text(
                                category.name.toUpperCase(),
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: const Color(0xFFFFFAF2),
                                ),
                              ),
                            ),
                            const Spacer(),
                            Icon(
                              _iconForCategory(category.id),
                              size: 36,
                              color: const Color(0xFFFFFAF2),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          artisan.skill,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            color: const Color(0xFFFFFAF2),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Guided by ${artisan.name} · ${artisan.location}',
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
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: difficultyTint.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: difficultyTint.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.signal_cellular_alt,
                          size: 16, color: difficultyTint),
                      const SizedBox(width: 6),
                      Text(
                        'Difficulty: ${artisan.difficultyLevel}',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: colors.outline),
                  ),
                  child: Text(
                    '${artisan.experienceYears} yrs exp',
                    style: theme.textTheme.labelMedium,
                  ),
                ),
              ],
            ),
            const TempleBorderDivider(verticalPadding: 16),
            Text('Skill Description', style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            HeritageCard(
              padding: const EdgeInsets.all(16),
              child: Text(category.description, style: theme.textTheme.bodyLarge),
            ),
            const SizedBox(height: 16),
            Text('History & Heritage', style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            HeritageCard(
              padding: const EdgeInsets.all(16),
              child: Text(
                artisan.history.isNotEmpty
                    ? artisan.history
                    : 'Passed down across generations of Indian artisans.',
                style: theme.textTheme.bodyLarge,
              ),
            ),
            const SizedBox(height: 16),
            Text('Required Materials', style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            HeritageCard(
              padding: const EdgeInsets.all(16),
              child: artisan.requiredMaterials.isEmpty
                  ? Text(
                      'Materials list will be shared by the artisan.',
                      style: theme.textTheme.bodyMedium,
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: artisan.requiredMaterials
                          .map(
                            (material) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.check_circle_outline,
                                    size: 18,
                                    color: colors.primary,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      material,
                                      style: theme.textTheme.bodyMedium?.copyWith(
                                        color: colors.onSurface,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),
            ),
            const SizedBox(height: 16),
            Text('Artisan Information', style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            HeritageCard(
              borderColor: colors.secondary.withValues(alpha: 0.55),
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 26,
                        backgroundColor:
                            colors.secondary.withValues(alpha: 0.2),
                        child: Text(
                          artisan.name.isNotEmpty ? artisan.name[0] : 'A',
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(artisan.name,
                                style: theme.textTheme.titleLarge),
                            Text(
                              artisan.skill,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined,
                          size: 18, color: colors.onSurfaceVariant),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          artisan.location,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.translate_outlined,
                          size: 18, color: colors.onSurfaceVariant),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Languages: ${artisan.language}',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(artisan.bio, style: theme.textTheme.bodyMedium),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => MentorshipRequestScreen(
                        category: category,
                        artisan: artisan,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.handshake_outlined),
                label: Text('Request Mentorship from ${artisan.name}'),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => SessionBookingScreen(
                        artisanName: artisan.name,
                        skillName: artisan.skill,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.event_available_outlined),
                label: const Text('Book Learning Session'),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: TextButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => FeedbackScreen(
                        initialTargetType: 'Artisan',
                        initialTargetName: artisan.name,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.star_outline),
                label: Text('Rate & Review ${artisan.name}'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
