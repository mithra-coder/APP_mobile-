import 'package:material_ui/material_ui.dart';

import '../models/mentorship_request.dart';
import '../models/skill_category.dart';
import '../services/local_storage_service.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';

/// Screen allowing learners to send a mentorship request to an artisan with
/// their preferred skill and learning interests.
class MentorshipRequestScreen extends StatefulWidget {
  const MentorshipRequestScreen({
    super.key,
    required this.category,
    required this.artisan,
    this.storageService = const LocalStorageService(),
    this.onRequestSent,
  });

  final SkillCategory category;
  final SkillArtisan artisan;
  final LocalStorageService storageService;
  final ValueChanged<MentorshipRequest>? onRequestSent;

  @override
  State<MentorshipRequestScreen> createState() =>
      _MentorshipRequestScreenState();
}

class _MentorshipRequestScreenState extends State<MentorshipRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _skillController;
  final TextEditingController _interestController = TextEditingController();
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _skillController = TextEditingController(text: widget.artisan.skill);
  }

  @override
  void dispose() {
    _skillController.dispose();
    _interestController.dispose();
    super.dispose();
  }

  String? _validateSkill(String? value) {
    if ((value?.trim() ?? '').isEmpty) {
      return 'Please enter your preferred skill';
    }
    return null;
  }

  String? _validateInterest(String? value) {
    if ((value?.trim() ?? '').length < 10) {
      return 'Describe your learning interests (at least 10 characters)';
    }
    return null;
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false) || _submitting) {
      return;
    }
    setState(() => _submitting = true);

    final request = MentorshipRequest(
      id: 'req-${DateTime.now().millisecondsSinceEpoch}',
      artisanName: widget.artisan.name,
      categoryName: widget.category.name,
      preferredSkill: _skillController.text.trim(),
      learningInterest: _interestController.text.trim(),
      createdAt: DateTime.now().toUtc(),
    );

    final existing = await widget.storageService.loadMentorshipRequests();
    await widget.storageService.saveMentorshipRequests([request, ...existing]);
    await widget.storageService.pushNotification(
      type: 'Mentorship Request',
      title: 'New request for ${request.preferredSkill}',
      body: 'Sent to ${request.artisanName} (${request.categoryName}).',
    );
    widget.onRequestSent?.call(request);

    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Mentorship request sent to ${widget.artisan.name}!',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Request Mentorship')),
      body: KolamBackdrop(
        opacity: 0.05,
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              children: [
                HeritageCard(
                  borderColor: colors.secondary.withValues(alpha: 0.55),
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor:
                            colors.secondary.withValues(alpha: 0.2),
                        child: Text(
                          widget.artisan.name.isNotEmpty
                              ? widget.artisan.name[0]
                              : 'A',
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.artisan.name,
                              style: theme.textTheme.titleLarge,
                            ),
                            Text(
                              '${widget.artisan.skill} · ${widget.artisan.location}',
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const TempleBorderDivider(verticalPadding: 16),
                TextFormField(
                  controller: _skillController,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Preferred Skill',
                    hintText: 'e.g., Kanchipuram Silk Weaving',
                    prefixIcon: Icon(Icons.handyman_outlined),
                  ),
                  validator: _validateSkill,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _interestController,
                  minLines: 4,
                  maxLines: 6,
                  textInputAction: TextInputAction.done,
                  decoration: const InputDecoration(
                    labelText: 'Learning Interests & Goals',
                    hintText:
                        'Tell the artisan what you would love to learn and practice...',
                    alignLabelWithHint: true,
                    prefixIcon: Icon(Icons.edit_note_outlined),
                  ),
                  validator: _validateInterest,
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _submitting ? null : _submit,
                    icon: const Icon(Icons.send_outlined),
                    label: Text(
                      _submitting ? 'Sending...' : 'Send Mentorship Request',
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Your request is saved locally on this device so you can track it anytime.',
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
