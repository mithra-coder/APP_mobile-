import 'package:material_ui/material_ui.dart';

import '../models/mentorship_request.dart';
import '../services/local_storage_service.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';

/// Shared screen allowing artisans to view, accept, or reject mentorship
/// requests, and learners to track the status of their submitted requests.
class MentorshipRequestsScreen extends StatefulWidget {
  const MentorshipRequestsScreen({
    super.key,
    required this.isArtisanView,
    this.storageService = const LocalStorageService(),
  });

  final bool isArtisanView;
  final LocalStorageService storageService;

  @override
  State<MentorshipRequestsScreen> createState() =>
      _MentorshipRequestsScreenState();
}

class _MentorshipRequestsScreenState extends State<MentorshipRequestsScreen> {
  List<MentorshipRequest> _requests = const [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadRequests();
  }

  Future<void> _loadRequests() async {
    final loaded = await widget.storageService.loadMentorshipRequests();
    if (!mounted) {
      return;
    }
    setState(() {
      _requests = loaded;
      _loading = false;
    });
  }

  Future<void> _updateStatus(MentorshipRequest target, String newStatus) async {
    final updated = _requests
        .map((r) => r.id == target.id ? r.copyWith(status: newStatus) : r)
        .toList();
    setState(() => _requests = updated);
    await widget.storageService.saveMentorshipRequests(updated);
    await widget.storageService.pushNotification(
      type: 'Request Approval',
      title: 'Mentorship request $newStatus',
      body: '${target.preferredSkill} with ${target.artisanName}.',
    );

    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Marked "${target.preferredSkill}" request as $newStatus',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Color _statusColor(String status, ColorScheme colors) {
    switch (status.toLowerCase()) {
      case 'accepted':
        return colors.tertiary;
      case 'rejected':
        return colors.error;
      default:
        return colors.secondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isArtisanView
              ? 'Mentorship Requests'
              : 'My Mentorship Requests',
        ),
      ),
      body: KolamBackdrop(
        opacity: 0.04,
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _requests.isEmpty
                ? EmptyStateView(
                    icon: Icons.handshake_outlined,
                    title: 'No mentorship requests yet',
                    message: widget.isArtisanView
                        ? 'Requests from learners will appear here for you to accept or reject.'
                        : 'Open any skill detail page to send a mentorship request to an artisan.',
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                    itemCount: _requests.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final req = _requests[index];
                      final badgeColor = _statusColor(req.status, colors);
                      return HeritageCard(
                        borderColor: badgeColor.withValues(alpha: 0.45),
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    req.preferredSkill,
                                    style: theme.textTheme.titleLarge,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: badgeColor.withValues(alpha: 0.16),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Text(
                                    req.status.toUpperCase(),
                                    style: theme.textTheme.labelMedium?.copyWith(
                                      color: colors.onSurface,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${req.categoryName} · Artisan: ${req.artisanName}',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              req.learningInterest,
                              style: theme.textTheme.bodyMedium,
                            ),
                            if (widget.isArtisanView &&
                                req.status == 'Pending') ...[
                              const SizedBox(height: 14),
                              Row(
                                children: [
                                  Expanded(
                                    child: FilledButton.icon(
                                      onPressed: () =>
                                          _updateStatus(req, 'Accepted'),
                                      icon: const Icon(Icons.check, size: 18),
                                      label: const Text('Accept'),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: () =>
                                          _updateStatus(req, 'Rejected'),
                                      icon: const Icon(Icons.close, size: 18),
                                      label: const Text('Reject'),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
