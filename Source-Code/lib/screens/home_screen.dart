import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../data/heritage_catalog.dart';
import '../models/bridge_item.dart';
import '../theme/app_theme.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.savedCount,
    required this.featuredItem,
    required this.isFeaturedSaved,
    required this.onExplore,
    required this.onSelectCategory,
    required this.onOpenSaved,
    required this.onToggleSave,
  });

  final int savedCount;
  final BridgeItem featuredItem;
  final bool isFeaturedSaved;
  final VoidCallback onExplore;
  final ValueChanged<String> onSelectCategory;
  final VoidCallback onOpenSaved;
  final ValueChanged<BridgeItem> onToggleSave;

  IconData _categoryIcon(String category) {
    switch (category) {
      case 'Traditions':
        return Icons.auto_awesome_outlined;
      case 'Crafts':
        return Icons.palette_outlined;
      case 'Festivals':
        return Icons.celebration_outlined;
      default:
        return Icons.menu_book_outlined;
    }
  }

  Color _categoryAccent(String category, ColorScheme colors) {
    switch (category) {
      case 'Traditions':
        return colors.primary;
      case 'Crafts':
        return colors.secondary;
      case 'Festivals':
        return const Color(0xFFB5542D);
      default:
        return colors.tertiary;
    }
  }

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
                    Text(
                      AppConstants.appName,
                      style: theme.textTheme.headlineMedium,
                    ),
                    Text(
                      'Vanakkam · Namaste',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colors.primary,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(26),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppTheme.deepTerracotta,
                    AppTheme.terracotta,
                    colors.tertiary,
                  ],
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
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.turmericGold.withValues(alpha: 0.28),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: const Color(0xFFFFDF9B).withValues(alpha: 0.6),
                          ),
                        ),
                        child: Text(
                          'HERITAGE · MODERN LIFE',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: const Color(0xFFFFF3D6),
                            letterSpacing: 0.9,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Keep timeless Indian culture alive every day',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: const Color(0xFFFFFAF2),
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Discover traditions, handloom crafts, festivals, and wisdom in a calm offline-first guide.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFFF7EADA),
                        ),
                      ),
                      const SizedBox(height: 18),
                      FilledButton.icon(
                        onPressed: onExplore,
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFFFFF6E8),
                          foregroundColor: AppTheme.deepTerracotta,
                        ),
                        icon: const Icon(Icons.explore),
                        label: const Text('Explore heritage'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const TempleBorderDivider(verticalPadding: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Browse by Theme', style: theme.textTheme.titleLarge),
              TextButton(
                onPressed: onExplore,
                child: const Text('View all'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.28,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: HeritageCatalog.categories.map((category) {
              final count = HeritageCatalog.items
                  .where((item) => item.category == category)
                  .length;
              final accent = _categoryAccent(category, colors);
              return HeritageCard(
                padding: const EdgeInsets.all(14),
                onTap: () => onSelectCategory(category),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(_categoryIcon(category), color: accent, size: 22),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(category, style: theme.textTheme.titleMedium),
                        Text(
                          '$count ${count == 1 ? 'story' : 'stories'}',
                          style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 22),
          Text('Featured Today', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          HeritageCard(
            borderColor: colors.secondary.withValues(alpha: 0.55),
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
                        featuredItem.category.toUpperCase(),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colors.onSurface,
                        ),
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
                const SizedBox(height: 8),
                Text(featuredItem.title, style: theme.textTheme.titleLarge),
                const SizedBox(height: 6),
                Text(featuredItem.summary, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
          const SizedBox(height: 14),
          HeritageCard(
            onTap: onOpenSaved,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: colors.tertiary.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(Icons.bookmark_outline, color: colors.tertiary),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Saved Collection', style: theme.textTheme.titleMedium),
                      Text(
                        savedCount == 0
                            ? 'Bookmark stories for offline reading'
                            : '$savedCount saved ${savedCount == 1 ? 'item' : 'items'} stored offline',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward, color: colors.onSurfaceVariant),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
