import 'package:material_ui/material_ui.dart';

import '../data/heritage_catalog.dart';
import '../models/bridge_item.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/heritage_card.dart';
import 'heritage_library_screen.dart';
import 'skill_browsing_screen.dart';
import 'skill_categories_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    super.key,
    required this.selectedCategory,
    required this.savedIds,
    required this.onCategoryChanged,
    required this.onToggleSave,
  });

  final String selectedCategory;
  final Set<String> savedIds;
  final ValueChanged<String> onCategoryChanged;
  final ValueChanged<BridgeItem> onToggleSave;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<BridgeItem> get _filteredItems {
    final normalized = _query.trim().toLowerCase();
    return HeritageCatalog.items.where((item) {
      final matchesCategory = widget.selectedCategory == 'All' ||
          item.category == widget.selectedCategory;
      final matchesQuery = normalized.isEmpty ||
          item.title.toLowerCase().contains(normalized) ||
          item.category.toLowerCase().contains(normalized) ||
          item.summary.toLowerCase().contains(normalized);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() => _query = '');
    widget.onCategoryChanged('All');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final items = _filteredItems;
    final categories = ['All', ...HeritageCatalog.categories];

    return Scaffold(
      appBar: AppBar(title: const Text('Explore Heritage')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 6, 20, 12),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search crafts, festivals, traditions...',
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
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = widget.selectedCategory == category;
                return FilterChip(
                  label: Text(category),
                  selected: isSelected,
                  showCheckmark: false,
                  onSelected: (_) => widget.onCategoryChanged(category),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: HeritageCard(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const SkillCategoriesScreen(),
                  ),
                );
              },
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                children: [
                  Icon(Icons.groups_outlined, color: colors.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Skill Categories & Featured Artisans',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                  ),
                  Icon(Icons.arrow_forward, color: colors.onSurfaceVariant, size: 18),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: HeritageCard(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const SkillBrowsingScreen(),
                  ),
                );
              },
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                children: [
                  Icon(Icons.auto_stories_outlined, color: colors.tertiary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Browse Traditional Skills Gallery',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                  ),
                  Icon(Icons.arrow_forward, color: colors.onSurfaceVariant, size: 18),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: HeritageCard(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const HeritageLibraryScreen(),
                  ),
                );
              },
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                children: [
                  Icon(Icons.library_books_outlined, color: colors.secondary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Heritage Knowledge Library',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                  ),
                  Icon(Icons.arrow_forward, color: colors.onSurfaceVariant, size: 18),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: items.isEmpty
                ? EmptyStateView(
                    icon: Icons.explore_outlined,
                    title: 'No matching stories',
                    message: 'Try another search term or switch back to all heritage themes.',
                    actionLabel: 'Clear filters',
                    onAction: _clearFilters,
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      final isSaved = widget.savedIds.contains(item.id);
                      return HeritageCard(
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
                                    item.category.toUpperCase(),
                                    style: theme.textTheme.labelMedium?.copyWith(
                                      color: colors.onSurface,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                IconButton(
                                  tooltip: isSaved ? 'Remove bookmark' : 'Save story',
                                  onPressed: () => widget.onToggleSave(item),
                                  icon: Icon(
                                    isSaved ? Icons.bookmark : Icons.bookmark_outline,
                                    color: colors.primary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(item.title, style: theme.textTheme.titleLarge),
                            const SizedBox(height: 6),
                            Text(item.summary, style: theme.textTheme.bodyMedium),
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
