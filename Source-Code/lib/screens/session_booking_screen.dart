import 'package:material_ui/material_ui.dart';

import '../models/learning_session.dart';
import '../services/local_storage_service.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';

/// Screen allowing learners to request learning sessions with artisans by
/// selecting available dates and preferred time slots.
class SessionBookingScreen extends StatefulWidget {
  const SessionBookingScreen({
    super.key,
    this.artisanName = 'Kala Devi',
    this.skillName = 'Kanchipuram Silk Weaving',
    this.storageService = const LocalStorageService(),
  });

  final String artisanName;
  final String skillName;
  final LocalStorageService storageService;

  @override
  State<SessionBookingScreen> createState() => _SessionBookingScreenState();
}

class _SessionBookingScreenState extends State<SessionBookingScreen> {
  static const List<String> _timeSlots = [
    '09:00 AM',
    '11:00 AM',
    '02:30 PM',
    '05:00 PM',
    '07:00 PM',
  ];

  final TextEditingController _notesController = TextEditingController();
  late List<String> _availableDates;
  late String _selectedDate;
  String _selectedSlot = _timeSlots.first;
  List<LearningSession> _sessions = const [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _availableDates = List.generate(5, (i) {
      final d = now.add(Duration(days: i + 1));
      return _formatDate(d);
    });
    _selectedDate = _availableDates.first;
    _loadSessions();
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime date) {
    final months = const [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${date.day.toString().padLeft(2, '0')} ${months[date.month - 1]} ${date.year}';
  }

  Future<void> _loadSessions() async {
    final loaded = await widget.storageService.loadLearningSessions();
    if (!mounted) {
      return;
    }
    setState(() {
      _sessions = loaded;
      _loading = false;
    });
  }

  Future<void> _pickCustomDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 1)),
      firstDate: now.add(const Duration(days: 1)),
      lastDate: now.add(const Duration(days: 90)),
    );
    if (picked == null) {
      return;
    }
    final label = _formatDate(picked);
    setState(() {
      if (!_availableDates.contains(label)) {
        _availableDates = [label, ..._availableDates];
      }
      _selectedDate = label;
    });
  }

  Future<void> _requestSession() async {
    final session = LearningSession(
      id: 'sess-${DateTime.now().millisecondsSinceEpoch}',
      artisanName: widget.artisanName,
      skillName: widget.skillName,
      dateLabel: _selectedDate,
      timeSlot: _selectedSlot,
      notes: _notesController.text.trim(),
      createdAt: DateTime.now().toUtc(),
    );

    final updated = [session, ..._sessions];
    _notesController.clear();
    setState(() => _sessions = updated);
    await widget.storageService.saveLearningSessions(updated);
    await widget.storageService.pushNotification(
      type: 'Session Update',
      title: 'Session requested: ${session.skillName}',
      body: '${session.dateLabel} at ${session.timeSlot} with ${session.artisanName}.',
    );

    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Session requested for $_selectedDate at $_selectedSlot',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Book Learning Session')),
      body: KolamBackdrop(
        opacity: 0.04,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            HeritageCard(
              borderColor: colors.secondary.withValues(alpha: 0.55),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Artisan Session', style: theme.textTheme.labelMedium),
                  const SizedBox(height: 4),
                  Text(widget.skillName, style: theme.textTheme.titleLarge),
                  Text(
                    'With ${widget.artisanName}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const TempleBorderDivider(verticalPadding: 16),
            Row(
              children: [
                Text('Available Dates', style: theme.textTheme.titleMedium),
                const Spacer(),
                TextButton.icon(
                  onPressed: _pickCustomDate,
                  icon: const Icon(Icons.calendar_today, size: 16),
                  label: const Text('Pick Date'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _availableDates.map((date) {
                return ChoiceChip(
                  label: Text(date),
                  selected: _selectedDate == date,
                  onSelected: (_) => setState(() => _selectedDate = date),
                );
              }).toList(),
            ),
            const SizedBox(height: 18),
            Text('Preferred Time Slot', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _timeSlots.map((slot) {
                return ChoiceChip(
                  label: Text(slot),
                  selected: _selectedSlot == slot,
                  onSelected: (_) => setState(() => _selectedSlot = slot),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _notesController,
              minLines: 2,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Session Notes (Optional)',
                hintText: 'Share questions or materials you already have...',
                prefixIcon: Icon(Icons.note_outlined),
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _requestSession,
                icon: const Icon(Icons.event_available_outlined),
                label: Text('Request $_selectedDate · $_selectedSlot'),
              ),
            ),
            const TempleBorderDivider(verticalPadding: 20),
            Text('Requested Sessions', style: theme.textTheme.titleLarge),
            const SizedBox(height: 10),
            if (_loading)
              const Center(child: CircularProgressIndicator())
            else if (_sessions.isEmpty)
              HeritageCard(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'No sessions requested yet. Pick a date and time slot above to book one.',
                  style: theme.textTheme.bodyMedium,
                ),
              )
            else
              ..._sessions.map(
                (session) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: HeritageCard(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                session.skillName,
                                style: theme.textTheme.titleMedium,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: colors.secondary.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Text(
                                session.status.toUpperCase(),
                                style: theme.textTheme.labelMedium,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${session.dateLabel} · ${session.timeSlot} · ${session.artisanName}',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (session.notes.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(session.notes, style: theme.textTheme.bodyMedium),
                        ],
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
