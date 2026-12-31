import 'package:material_ui/material_ui.dart';

import '../data/heritage_library_data.dart';
import '../models/library_entry.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';

/// Heritage Library screen with search and section filters covering
/// traditional techniques, cultural background, history, and preservation.
class HeritageLibraryScreen extends StatefulWidget {
  const HeritageLibraryScreen({super.key});

  @override
  State<HeritageLibraryScreen> createState() => _HeritageLibraryScreenState();
}

class _HeritageLibraryScreenState extends State<HeritageLibraryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedSection = 'All';
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<LibraryEntry> get _filteredEntries {
    final q = _query.trim().toLowerCase();
    return HeritageLibraryData.entries.where((entry) {
      final matchesSection =
          _selectedSection == 'All' || entry.section == _selectedSection;
      final matchesQuery = q.isEmpty ||
          entry.title.toLowerCase().contains(q) ||
          entry.section.toLowerCase().contains(q) ||
          entry.region.toLowerCase().contains(q) ||
          entry.summary.toLowerCase().contains(q);
      return matchesSection && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final sections = ['All', ...HeritageLibraryData.sections];
    final entries = _filteredEntries;

    return Scaffold(
      appBar: AppBar(title: const Text('Heritage Library')),
      body: KolamBackdrop(
        opacity: 0.04,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 10),
              child: TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Search techniques, history, preservation...',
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
                itemCount: sections.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final section = sections[index];
                  return FilterChip(
                    label: Text(section),
                    selected: _selectedSection == section,
                    showCheckmark: false,
                    onSelected: (_) =>
                        setState(() => _selectedSection = section),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: entries.isEmpty
                  ? EmptyStateView(
                      icon: Icons.library_books_outlined,
                      title: 'No library entries found',
                      message:
                          'Try another keyword or switch back to all sections.',
                      actionLabel: 'Reset filters',
                      onAction: () {
                        _searchController.clear();
                        setState(() {
                          _query = '';
                          _selectedSection = 'All';
                        });
                      },
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
                      itemCount: entries.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final entry = entries[index];
                        return HeritageCard(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    LibraryEntryDetailScreen(entry: entry),
                              ),
                            );
                          },
                          padding: const EdgeInsets.all(16),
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
                                      color: colors.secondary
                                          .withValues(alpha: 0.16),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Text(
                                      entry.section.toUpperCase(),
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(color: colors.onSurface),
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    entry.region,
                                    style: theme.textTheme.labelMedium
                                        ?.copyWith(color: colors.primary),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(entry.title, style: theme.textTheme.titleLarge),
                              const SizedBox(height: 6),
                              Text(
                                entry.summary,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Full article reader view for a single Heritage Library entry.
class LibraryEntryDetailScreen extends StatelessWidget {
  const LibraryEntryDetailScreen({
    super.key,
    required this.entry,
  });

  final LibraryEntry entry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(entry.section)),
      body: KolamBackdrop(
        opacity: 0.04,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(
              entry.section.toUpperCase(),
              style: theme.textTheme.labelMedium?.copyWith(
                color: colors.primary,
                letterSpacing: 0.9,
              ),
            ),
            const SizedBox(height: 6),
            Text(entry.title, style: theme.textTheme.headlineMedium),
            const SizedBox(height: 4),
            Text(entry.region, style: theme.textTheme.titleSmall),
            const TempleBorderDivider(verticalPadding: 16),
            HeritageCard(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.summary,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(entry.content, style: theme.textTheme.bodyLarge),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
