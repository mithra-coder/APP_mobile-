import 'package:material_ui/material_ui.dart';

import '../models/skill_lesson.dart';
import '../services/local_storage_service.dart';
import '../theme/app_theme.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';

/// Learning section where artisans upload traditional skill lessons (title,
/// description, image URL, and video link) and learners can browse them.
class LearningSectionScreen extends StatefulWidget {
  const LearningSectionScreen({
    super.key,
    required this.canUpload,
    this.authorName = 'MarabuBridge Artisan',
    this.storageService = const LocalStorageService(),
  });

  final bool canUpload;
  final String authorName;
  final LocalStorageService storageService;

  @override
  State<LearningSectionScreen> createState() => _LearningSectionScreenState();
}

class _LearningSectionScreenState extends State<LearningSectionScreen> {
  static const List<String> _categories = [
    'Pottery',
    'Weaving',
    'Wood Carving',
    'Traditional Painting',
    'Embroidery',
  ];

  List<SkillLesson> _lessons = const [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadLessons();
  }

  Future<void> _loadLessons() async {
    final loaded = await widget.storageService.loadSkillLessons();
    if (!mounted) {
      return;
    }
    setState(() {
      _lessons = loaded;
      _loading = false;
    });
  }

  Future<void> _addLesson(SkillLesson lesson) async {
    final updated = [lesson, ..._lessons];
    setState(() => _lessons = updated);
    await widget.storageService.saveSkillLessons(updated);
    await widget.storageService.pushNotification(
      type: 'New Lesson',
      title: 'New lesson: ${lesson.title}',
      body: '${lesson.category} lesson published by ${lesson.authorName}.',
    );

    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Uploaded lesson: "${lesson.title}"'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _openUploadSheet() {
    final formKey = GlobalKey<FormState>();
    final titleController = TextEditingController();
    final descController = TextEditingController();
    final imageController = TextEditingController();
    final videoController = TextEditingController();
    var selectedCategory = _categories.first;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  20,
                  16,
                  20,
                  MediaQuery.of(context).viewInsets.bottom + 24,
                ),
                child: Form(
                  key: formKey,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Upload Skill Lesson',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const TempleBorderDivider(verticalPadding: 10),
                        TextFormField(
                          controller: titleController,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            labelText: 'Lesson Title',
                            hintText: 'e.g., Preparing Natural River Clay',
                            prefixIcon: Icon(Icons.title),
                          ),
                          validator: (v) => (v?.trim() ?? '').isEmpty
                              ? 'Enter a lesson title'
                              : null,
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          initialValue: selectedCategory,
                          decoration: const InputDecoration(
                            labelText: 'Category',
                            prefixIcon: Icon(Icons.category_outlined),
                          ),
                          items: _categories
                              .map(
                                (c) => DropdownMenuItem(
                                  value: c,
                                  child: Text(c),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setModalState(() => selectedCategory = value);
                            }
                          },
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: descController,
                          minLines: 3,
                          maxLines: 5,
                          decoration: const InputDecoration(
                            labelText: 'Description',
                            hintText: 'Share step-by-step guidance and tips...',
                            alignLabelWithHint: true,
                            prefixIcon: Icon(Icons.description_outlined),
                          ),
                          validator: (v) => (v?.trim() ?? '').length < 10
                              ? 'Enter at least 10 characters'
                              : null,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: imageController,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            labelText: 'Image URL (Optional)',
                            hintText: 'https://example.com/lesson-cover.jpg',
                            prefixIcon: Icon(Icons.image_outlined),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: videoController,
                          textInputAction: TextInputAction.done,
                          decoration: const InputDecoration(
                            labelText: 'Video Link (Optional)',
                            hintText: 'https://youtube.com/watch?v=...',
                            prefixIcon: Icon(Icons.play_circle_outline),
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: () {
                              if (!(formKey.currentState?.validate() ??
                                  false)) {
                                return;
                              }
                              final lesson = SkillLesson(
                                id: 'lesson-${DateTime.now().millisecondsSinceEpoch}',
                                title: titleController.text.trim(),
                                category: selectedCategory,
                                description: descController.text.trim(),
                                imageUrl: imageController.text.trim(),
                                videoUrl: videoController.text.trim(),
                                authorName: widget.authorName,
                                createdAt: DateTime.now().toUtc(),
                              );
                              Navigator.of(context).pop();
                              _addLesson(lesson);
                            },
                            icon: const Icon(Icons.upload_outlined),
                            label: const Text('Publish Lesson'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Traditional Skill Lessons')),
      floatingActionButton: widget.canUpload
          ? FloatingActionButton.extended(
              onPressed: _openUploadSheet,
              icon: const Icon(Icons.add),
              label: const Text('Upload Lesson'),
            )
          : null,
      body: KolamBackdrop(
        opacity: 0.04,
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _lessons.isEmpty
                ? EmptyStateView(
                    icon: Icons.menu_book_outlined,
                    title: 'No lessons uploaded yet',
                    message: widget.canUpload
                        ? 'Tap "Upload Lesson" to share traditional techniques, images, and video links.'
                        : 'Lessons published by artisans will appear here for you to learn.',
                    actionLabel: widget.canUpload ? 'Upload Lesson' : null,
                    onAction: widget.canUpload ? _openUploadSheet : null,
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 88),
                    itemCount: _lessons.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final lesson = _lessons[index];
                      return HeritageCard(
                        padding: EdgeInsets.zero,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(19),
                              ),
                              child: DecoratedBox(
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      AppTheme.deepTerracotta,
                                      AppTheme.peacockTeal,
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                child: KolamBackdrop(
                                  patternColor: const Color(0xFFFFE7C2),
                                  opacity: 0.16,
                                  child: Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: Row(
                                      children: [
                                        Container(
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
                                            lesson.category.toUpperCase(),
                                            style: theme.textTheme.labelMedium
                                                ?.copyWith(
                                              color: const Color(0xFFFFFAF2),
                                            ),
                                          ),
                                        ),
                                        const Spacer(),
                                        if (lesson.videoUrl.isNotEmpty)
                                          const Icon(
                                            Icons.play_circle_fill,
                                            color: Color(0xFFFFF3D6),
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
                                    lesson.title,
                                    style: theme.textTheme.titleLarge,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    lesson.description,
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                  const SizedBox(height: 10),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 6,
                                    children: [
                                      if (lesson.imageUrl.isNotEmpty)
                                        Chip(
                                          avatar: const Icon(
                                            Icons.image_outlined,
                                            size: 16,
                                          ),
                                          label: Text(
                                            lesson.imageUrl,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      if (lesson.videoUrl.isNotEmpty)
                                        Chip(
                                          avatar: const Icon(
                                            Icons.play_circle_outline,
                                            size: 16,
                                          ),
                                          label: Text(
                                            lesson.videoUrl,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'By ${lesson.authorName}',
                                    style: theme.textTheme.labelMedium?.copyWith(
                                      color: colors.primary,
                                    ),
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
    );
  }
}
