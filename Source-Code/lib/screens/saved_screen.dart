import 'package:material_ui/material_ui.dart';

import '../models/bridge_item.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({
    super.key,
    required this.savedItems,
    required this.onToggleSave,
    required this.onExplore,
  });

  final List<BridgeItem> savedItems;
  final ValueChanged<BridgeItem> onToggleSave;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Saved')),
      body: savedItems.isEmpty
          ? EmptyStateView(
              icon: Icons.bookmark_outline,
              title: 'No saved stories yet',
              message:
                  'Bookmark traditions, crafts, or festivals from Explore to keep them offline.',
              actionLabel: 'Explore heritage',
              onAction: onExplore,
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                Text(
                  '${savedItems.length} saved ${savedItems.length == 1 ? 'story' : 'stories'} available offline',
                  style: theme.textTheme.titleSmall,
                ),
                const TempleBorderDivider(verticalPadding: 12),
                ...savedItems.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: HeritageCard(
                      padding: const EdgeInsets.all(18),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.category.toUpperCase(),
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    color: colors.primary,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(item.title, style: theme.textTheme.titleLarge),
                                const SizedBox(height: 6),
                                Text(item.summary, style: theme.textTheme.bodyMedium),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: 'Remove bookmark',
                            onPressed: () => onToggleSave(item),
                            icon: Icon(Icons.bookmark, color: colors.primary),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
