import 'package:material_ui/material_ui.dart';

import '../models/learner_profile.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';

/// Form screen allowing learners to create or edit their profile:
/// basic personal info, interests, preferred traditional skills, and goals.
class LearnerProfileScreen extends StatefulWidget {
  const LearnerProfileScreen({
    super.key,
    required this.onSaved,
    this.initialProfile,
    this.defaultName = '',
  });

  final ValueChanged<LearnerProfile> onSaved;
  final LearnerProfile? initialProfile;
  final String defaultName;

  @override
  State<LearnerProfileScreen> createState() => _LearnerProfileScreenState();
}

class _LearnerProfileScreenState extends State<LearnerProfileScreen> {
  static const List<String> _interestOptions = [
    'Traditions',
    'Crafts',
    'Festivals',
    'Wisdom',
    'Music & Dance',
    'Heritage Food',
  ];

  static const List<String> _skillOptions = [
    'Kolam & Rangoli',
    'Handloom Weaving',
    'Tanjore Painting',
    'Pottery & Clay',
    'Classical Music',
    'Folk Storytelling',
  ];

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _locationController;
  late final TextEditingController _languageController;
  late final TextEditingController _goalsController;
  late final Set<String> _selectedInterests;
  late final Set<String> _selectedSkills;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialProfile;
    _nameController = TextEditingController(
      text: initial?.fullName ?? widget.defaultName,
    );
    _locationController = TextEditingController(text: initial?.location ?? '');
    _languageController =
        TextEditingController(text: initial?.preferredLanguage ?? '');
    _goalsController =
        TextEditingController(text: initial?.learningGoals ?? '');
    _selectedInterests = {...?initial?.interests};
    _selectedSkills = {...?initial?.preferredSkills};
  }

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _languageController.dispose();
    _goalsController.dispose();
    super.dispose();
  }

  String? _requiredText(String? value, String label) {
    if ((value?.trim() ?? '').isEmpty) {
      return 'Please enter $label';
    }
    return null;
  }

  String? _validateGoals(String? value) {
    if ((value?.trim() ?? '').length < 10) {
      return 'Share your learning goals (at least 10 characters)';
    }
    return null;
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    final profile = LearnerProfile(
      fullName: _nameController.text.trim(),
      location: _locationController.text.trim(),
      preferredLanguage: _languageController.text.trim(),
      interests: _selectedInterests.toList(),
      preferredSkills: _selectedSkills.toList(),
      learningGoals: _goalsController.text.trim(),
      updatedAt: DateTime.now().toUtc(),
    );
    widget.onSaved(profile);
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isEditing = widget.initialProfile != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Learner Profile' : 'Create Learner Profile'),
      ),
      body: KolamBackdrop(
        opacity: 0.05,
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              children: [
                Center(
                  child: Column(
                    children: [
                      const MandalaBadge(size: 56),
                      const SizedBox(height: 10),
                      Text(
                        'Your Learning Journey',
                        style: theme.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Personalize the traditional skills you want to discover.',
                        style: theme.textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const TempleBorderDivider(verticalPadding: 16),
                HeritageCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _nameController,
                        textInputAction: TextInputAction.next,
                        textCapitalization: TextCapitalization.words,
                        decoration: const InputDecoration(
                          labelText: 'Full Name',
                          hintText: 'Enter your full name',
                          prefixIcon: Icon(Icons.person_outline),
                        ),
                        validator: (v) => _requiredText(v, 'your full name'),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _locationController,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          labelText: 'Location',
                          hintText: 'e.g., Chennai, Tamil Nadu',
                          prefixIcon: Icon(Icons.location_on_outlined),
                        ),
                        validator: (v) => _requiredText(v, 'your location'),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _languageController,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          labelText: 'Preferred Language',
                          hintText: 'e.g., Tamil, English',
                          prefixIcon: Icon(Icons.translate_outlined),
                        ),
                        validator: (v) =>
                            _requiredText(v, 'your preferred language'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                HeritageCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Cultural Interests', style: theme.textTheme.titleMedium),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _interestOptions.map((interest) {
                          final selected = _selectedInterests.contains(interest);
                          return FilterChip(
                            label: Text(interest),
                            selected: selected,
                            onSelected: (value) {
                              setState(() {
                                if (value) {
                                  _selectedInterests.add(interest);
                                } else {
                                  _selectedInterests.remove(interest);
                                }
                              });
                            },
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                HeritageCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Preferred Traditional Skills',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _skillOptions.map((skill) {
                          final selected = _selectedSkills.contains(skill);
                          return FilterChip(
                            label: Text(skill),
                            selected: selected,
                            onSelected: (value) {
                              setState(() {
                                if (value) {
                                  _selectedSkills.add(skill);
                                } else {
                                  _selectedSkills.remove(skill);
                                }
                              });
                            },
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _goalsController,
                  minLines: 3,
                  maxLines: 5,
                  textInputAction: TextInputAction.done,
                  decoration: const InputDecoration(
                    labelText: 'Learning Goals',
                    hintText: 'What traditional skills do you hope to practice?',
                    alignLabelWithHint: true,
                    prefixIcon: Icon(Icons.flag_outlined),
                  ),
                  validator: _validateGoals,
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _save,
                    icon: const Icon(Icons.save_outlined),
                    label: Text(
                      isEditing ? 'Save Changes' : 'Save Learner Profile',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
