import 'package:material_ui/material_ui.dart';

import '../data/skill_categories_data.dart';
import '../models/skill_category.dart';
import '../theme/app_theme.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';

/// Browsing page where learners explore traditional skills with visual
/// heritage artwork banners, descriptions, and full artisan details.
class SkillBrowsingScreen extends StatefulWidget {
  const SkillBrowsingScreen({
    super.key,
    this.initialCategory = 'All',
  });

  final String initialCategory;

  @override
  State<SkillBrowsingScreen> createState() => _SkillBrowsingScreenState();
}

class _SkillBrowsingScreenState extends State<SkillBrowsingScreen> {
  final TextEditingController _searchController = TextEditingController();
  late String _selectedCategory;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_SkillBrowseEntry> get _allEntries {
    final entries = <_SkillBrowseEntry>[];
    for (final category in SkillCategoriesData.categories) {
      for (final artisan in category.artisans) {
        entries.add(_SkillBrowseEntry(category: category, artisan: artisan));
      }
    }
    return entries;
  }

  List<_SkillBrowseEntry> get _filteredEntries {
    final q = _query.trim().toLowerCase();
    return _allEntries.where((entry) {
      final matchesCategory = _selectedCategory == 'All' ||
          entry.category.name == _selectedCategory;
      final matchesQuery = q.isEmpty ||
          entry.artisan.skill.toLowerCase().contains(q) ||
          entry.category.name.toLowerCase().contains(q) ||
          entry.artisan.name.toLowerCase().contains(q) ||
          entry.artisan.location.toLowerCase().contains(q) ||
          entry.artisan.bio.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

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

  void _openDetails(_SkillBrowseEntry entry) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final gradient = _gradientForCategory(entry.category.id);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: colors.outline,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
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
                      child: SizedBox(
                        height: 120,
                        width: double.infinity,
                        child: Center(
                          child: Icon(
                            _iconForCategory(entry.category.id),
                            size: 52,
                            color: const Color(0xFFFFFAF2),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  entry.category.name.toUpperCase(),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(entry.artisan.skill, style: theme.textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text(entry.category.description, style: theme.textTheme.bodyMedium),
                const TempleBorderDivider(verticalPadding: 14),
                Text('About the Artisan', style: theme.textTheme.titleMedium),
                const SizedBox(height: 6),
                Text(entry.artisan.name, style: theme.textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(
                  '${entry.artisan.experienceYears} years experience · ${entry.artisan.location}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Languages: ${entry.artisan.language}',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 8),
                Text(entry.artisan.bio, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final categoryNames = [
      'All',
      ...SkillCategoriesData.categories.map((c) => c.name),
    ];
    final entries = _filteredEntries;

    return Scaffold(
      appBar: AppBar(title: const Text('Browse Traditional Skills')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 6, 20, 10),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search skill, craft, artisan, or place...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear search',
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      ),
              ),
            ),
          ),
          SizedBox(
            height: 42,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: categoryNames.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final name = categoryNames[index];
                return FilterChip(
                  label: Text(name),
                  selected: _selectedCategory == name,
                  showCheckmark: false,
                  onSelected: (_) => setState(() => _selectedCategory = name),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: entries.isEmpty
                ? EmptyStateView(
                    icon: Icons.search_off_outlined,
                    title: 'No skills found',
                    message: 'Try a different keyword or select another category.',
                    actionLabel: 'Reset filters',
                    onAction: () {
                      _searchController.clear();
                      setState(() {
                        _query = '';
                        _selectedCategory = 'All';
                      });
                    },
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
                    itemCount: entries.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final entry = entries[index];
                      final gradient = _gradientForCategory(entry.category.id);
                      return HeritageCard(
                        onTap: () => _openDetails(entry),
                        padding: EdgeInsets.zero,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(19),
                              ),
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
                                  child: SizedBox(
                                    height: 126,
                                    width: double.infinity,
                                    child: Stack(
                                      children: [
                                        Center(
                                          child: Icon(
                                            _iconForCategory(entry.category.id),
                                            size: 54,
                                            color: const Color(0xFFFFFAF2),
                                          ),
                                        ),
                                        Positioned(
                                          left: 14,
                                          top: 12,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFFFFAF2)
                                                  .withValues(alpha: 0.22),
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                            ),
                                            child: Text(
                                              entry.category.name.toUpperCase(),
                                              style: theme
                                                  .textTheme.labelMedium
                                                  ?.copyWith(
                                                color: const Color(0xFFFFFAF2),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    entry.artisan.skill,
                                    style: theme.textTheme.titleLarge,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    entry.artisan.bio,
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 16,
                                        backgroundColor: colors.secondary
                                            .withValues(alpha: 0.2),
                                        child: Text(
                                          entry.artisan.name[0],
                                          style: theme.textTheme.labelLarge,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              entry.artisan.name,
                                              style: theme.textTheme.titleSmall
                                                  ?.copyWith(
                                                color: colors.onSurface,
                                              ),
                                            ),
                                            Text(
                                              '${entry.artisan.experienceYears} yrs · ${entry.artisan.location}',
                                              style: theme.textTheme.bodyMedium
                                                  ?.copyWith(fontSize: 12),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Icon(
                                        Icons.arrow_forward,
                                        size: 18,
                                        color: colors.onSurfaceVariant,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _SkillBrowseEntry {
  const _SkillBrowseEntry({
    required this.category,
    required this.artisan,
  });

  final SkillCategory category;
  final SkillArtisan artisan;
}
