import 'package:material_ui/material_ui.dart';

import '../models/app_notification.dart';
import '../services/local_storage_service.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';

/// In-app notifications center covering mentorship requests, approvals,
/// new lessons, session updates, and messages.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({
    super.key,
    this.storageService = const LocalStorageService(),
  });

  final LocalStorageService storageService;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const List<String> _filters = [
    'All',
    'Mentorship Request',
    'Request Approval',
    'New Lesson',
    'Session Update',
    'Message',
  ];

  List<AppNotification> _notifications = const [];
  String _selectedFilter = 'All';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  Future<void> _loadNotifications() async {
    final loaded = await widget.storageService.loadNotifications();
    if (!mounted) {
      return;
    }
    setState(() {
      _notifications = loaded;
      _loading = false;
    });
  }

  Future<void> _markAllRead() async {
    final updated = _notifications.map((n) => n.copyWith(isRead: true)).toList();
    setState(() => _notifications = updated);
    await widget.storageService.saveNotifications(updated);
  }

  Future<void> _markRead(AppNotification item) async {
    if (item.isRead) {
      return;
    }
    final updated = _notifications
        .map((n) => n.id == item.id ? n.copyWith(isRead: true) : n)
        .toList();
    setState(() => _notifications = updated);
    await widget.storageService.saveNotifications(updated);
  }

  IconData _iconForType(String type) {
    switch (type) {
      case 'Mentorship Request':
      case 'Request Approval':
        return Icons.handshake_outlined;
      case 'New Lesson':
        return Icons.menu_book_outlined;
      case 'Session Update':
        return Icons.event_available_outlined;
      case 'Message':
        return Icons.chat_bubble_outline;
      default:
        return Icons.notifications_outlined;
    }
  }

  Color _colorForType(String type, ColorScheme colors) {
    switch (type) {
      case 'Request Approval':
        return colors.tertiary;
      case 'New Lesson':
        return colors.primary;
      case 'Session Update':
        return colors.secondary;
      default:
        return colors.primary;
    }
  }

  List<AppNotification> get _filtered {
    if (_selectedFilter == 'All') {
      return _notifications;
    }
    return _notifications.where((n) => n.type == _selectedFilter).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final items = _filtered;
    final hasUnread = _notifications.any((n) => !n.isRead);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          if (hasUnread)
            TextButton(
              onPressed: _markAllRead,
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: KolamBackdrop(
        opacity: 0.04,
        child: Column(
          children: [
            SizedBox(
              height: 44,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: _filters.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final filter = _filters[index];
                  return FilterChip(
                    label: Text(filter),
                    selected: _selectedFilter == filter,
                    showCheckmark: false,
                    onSelected: (_) => setState(() => _selectedFilter = filter),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : items.isEmpty
                      ? const EmptyStateView(
                          icon: Icons.notifications_none_outlined,
                          title: 'No notifications yet',
                          message:
                              'Updates for mentorship requests, approvals, new lessons, sessions, and messages will appear here.',
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
                          itemCount: items.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final item = items[index];
                            final accent = _colorForType(item.type, colors);
                            return HeritageCard(
                              onTap: () => _markRead(item),
                              borderColor: item.isRead
                                  ? colors.outline
                                  : accent.withValues(alpha: 0.6),
                              padding: const EdgeInsets.all(14),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: accent.withValues(alpha: 0.14),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      _iconForType(item.type),
                                      color: accent,
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                item.type.toUpperCase(),
                                                style: theme
                                                    .textTheme.labelMedium
                                                    ?.copyWith(color: accent),
                                              ),
                                            ),
                                            if (!item.isRead)
                                              Container(
                                                width: 8,
                                                height: 8,
                                                decoration: BoxDecoration(
                                                  color: colors.primary,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          item.title,
                                          style: theme.textTheme.titleMedium,
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          item.body,
                                          style: theme.textTheme.bodyMedium,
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
      ),
    );
  }
}
