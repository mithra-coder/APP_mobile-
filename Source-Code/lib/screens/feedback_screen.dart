import 'package:material_ui/material_ui.dart';

import '../models/feedback_review.dart';
import '../services/local_storage_service.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';

/// Screen allowing learners to submit ratings and feedback for artisans,
/// mentorship sessions, and learning experiences.
class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({
    super.key,
    this.initialTargetType = 'Artisan',
    this.initialTargetName = '',
    this.storageService = const LocalStorageService(),
  });

  final String initialTargetType;
  final String initialTargetName;
  final LocalStorageService storageService;

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  static const List<String> _targetTypes = [
    'Artisan',
    'Mentorship Session',
    'Learning Experience',
  ];

  final _formKey = GlobalKey<FormState>();
  late String _selectedType;
  late final TextEditingController _targetController;
  final TextEditingController _commentController = TextEditingController();
  int _rating = 5;
  List<FeedbackReview> _reviews = const [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _selectedType = _targetTypes.contains(widget.initialTargetType)
        ? widget.initialTargetType
        : _targetTypes.first;
    _targetController = TextEditingController(text: widget.initialTargetName);
    _loadReviews();
  }

  @override
  void dispose() {
    _targetController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _loadReviews() async {
    final loaded = await widget.storageService.loadFeedbackReviews();
    if (!mounted) {
      return;
    }
    setState(() {
      _reviews = loaded;
      _loading = false;
    });
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    final review = FeedbackReview(
      id: 'rev-${DateTime.now().millisecondsSinceEpoch}',
      targetType: _selectedType,
      targetName: _targetController.text.trim(),
      rating: _rating,
      comment: _commentController.text.trim(),
      createdAt: DateTime.now().toUtc(),
    );

    final updated = [review, ..._reviews];
    _commentController.clear();
    setState(() {
      _reviews = updated;
      _rating = 5;
    });
    await widget.storageService.saveFeedbackReviews(updated);

    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Thank you for your feedback!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Ratings & Feedback')),
      body: KolamBackdrop(
        opacity: 0.04,
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              Text('What are you reviewing?', style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _targetTypes.map((type) {
                  return ChoiceChip(
                    label: Text(type),
                    selected: _selectedType == type,
                    onSelected: (_) => setState(() => _selectedType = type),
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _targetController,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: '$_selectedType Name',
                  hintText: 'e.g., Kala Devi / Clay Diya Lesson',
                  prefixIcon: const Icon(Icons.person_outline),
                ),
                validator: (v) => (v?.trim() ?? '').isEmpty
                    ? 'Please enter a name'
                    : null,
              ),
              const SizedBox(height: 14),
              HeritageCard(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Rating ($_rating / 5)',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: List.generate(5, (index) {
                        final star = index + 1;
                        return IconButton(
                          tooltip: 'Rate $star star${star == 1 ? '' : 's'}',
                          onPressed: () => setState(() => _rating = star),
                          icon: Icon(
                            star <= _rating ? Icons.star : Icons.star_border,
                            color: colors.secondary,
                            size: 32,
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _commentController,
                minLines: 3,
                maxLines: 5,
                decoration: const InputDecoration(
                  labelText: 'Your Feedback',
                  hintText: 'Share what you learned or how the session helped...',
                  alignLabelWithHint: true,
                  prefixIcon: Icon(Icons.rate_review_outlined),
                ),
                validator: (v) => (v?.trim() ?? '').length < 8
                    ? 'Write at least 8 characters of feedback'
                    : null,
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.send_outlined),
                  label: const Text('Submit Feedback'),
                ),
              ),
              const TempleBorderDivider(verticalPadding: 20),
              Text('Submitted Feedback', style: theme.textTheme.titleLarge),
              const SizedBox(height: 10),
              if (_loading)
                const Center(child: CircularProgressIndicator())
              else if (_reviews.isEmpty)
                HeritageCard(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'No feedback submitted yet. Share your experience above.',
                    style: theme.textTheme.bodyMedium,
                  ),
                )
              else
                ..._reviews.map(
                  (rev) => Padding(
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
                                  rev.targetName,
                                  style: theme.textTheme.titleMedium,
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: List.generate(5, (i) {
                                  return Icon(
                                    i < rev.rating
                                        ? Icons.star
                                        : Icons.star_border,
                                    size: 16,
                                    color: colors.secondary,
                                  );
                                }),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            rev.targetType.toUpperCase(),
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colors.primary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(rev.comment, style: theme.textTheme.bodyMedium),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
