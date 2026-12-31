import 'package:material_ui/material_ui.dart';

import '../data/skill_categories_data.dart';
import '../models/skill_category.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';
import 'skill_detail_screen.dart';

/// Directory screen listing traditional skill categories (Pottery, Weaving,
/// Wood Carving, Traditional Painting, Embroidery) with navigation to artisan
/// details.
class SkillCategoriesScreen extends StatelessWidget {
  const SkillCategoriesScreen({super.key});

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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Skill Categories & Artisans')),
      body: KolamBackdrop(
        opacity: 0.05,
        child: ListView.separated(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          itemCount: SkillCategoriesData.categories.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final category = SkillCategoriesData.categories[index];
            return HeritageCard(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => SkillCategoryDetailScreen(category: category),
                  ),
                );
              },
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colors.primary.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      _iconForCategory(category.id),
                      color: colors.primary,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(category.name, style: theme.textTheme.titleLarge),
                        const SizedBox(height: 4),
                        Text(
                          category.description,
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${category.artisans.length} featured artisans',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward, color: colors.onSurfaceVariant),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Detail view showing all artisans belonging to a selected skill category.
class SkillCategoryDetailScreen extends StatelessWidget {
  const SkillCategoryDetailScreen({
    super.key,
    required this.category,
  });

  final SkillCategory category;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(category.name)),
      body: KolamBackdrop(
        opacity: 0.05,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(category.description, style: theme.textTheme.bodyLarge),
            const TempleBorderDivider(verticalPadding: 16),
            Text('Featured Artisans', style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            ...category.artisans.map(
              (artisan) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: HeritageCard(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => SkillDetailScreen(
                          category: category,
                          artisan: artisan,
                        ),
                      ),
                    );
                  },
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 22,
                            backgroundColor:
                                colors.secondary.withValues(alpha: 0.18),
                            child: Text(
                              artisan.name.isNotEmpty ? artisan.name[0] : 'A',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: colors.onSurface,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  artisan.name,
                                  style: theme.textTheme.titleLarge,
                                ),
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
                      Text(
                        '${artisan.experienceYears} years experience · ${artisan.location}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Languages: ${artisan.language}',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(artisan.bio, style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
