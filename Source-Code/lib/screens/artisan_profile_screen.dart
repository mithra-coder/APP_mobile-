import 'package:material_ui/material_ui.dart';

import '../models/artisan_profile.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';

/// Form screen allowing artisans to create or edit their detailed profile:
/// photo, traditional skill, experience, location, language, and biography.
class ArtisanProfileScreen extends StatefulWidget {
  const ArtisanProfileScreen({
    super.key,
    required this.onSaved,
    this.initialProfile,
  });

  final ValueChanged<ArtisanProfile> onSaved;
  final ArtisanProfile? initialProfile;

  @override
  State<ArtisanProfileScreen> createState() => _ArtisanProfileScreenState();
}

class _ArtisanProfileScreenState extends State<ArtisanProfileScreen> {
  static const List<_AvatarPreset> _presets = [
    _AvatarPreset('preset:lotus', 'Lotus', Icons.local_florist_outlined),
    _AvatarPreset('preset:weaver', 'Weaver', Icons.texture_outlined),
    _AvatarPreset('preset:potter', 'Potter', Icons.coffee_maker_outlined),
    _AvatarPreset('preset:painter', 'Painter', Icons.brush_outlined),
  ];

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _photoUrlController;
  late final TextEditingController _skillController;
  late final TextEditingController _experienceController;
  late final TextEditingController _locationController;
  late final TextEditingController _languageController;
  late final TextEditingController _bioController;
  late String _selectedPhotoSource;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialProfile;
    _selectedPhotoSource = initial?.photoSource ?? 'preset:lotus';
    _photoUrlController = TextEditingController(
      text: _selectedPhotoSource.startsWith('preset:')
          ? ''
          : _selectedPhotoSource,
    );
    _skillController =
        TextEditingController(text: initial?.traditionalSkill ?? '');
    _experienceController = TextEditingController(
      text: initial == null ? '' : initial.experienceYears.toString(),
    );
    _locationController = TextEditingController(text: initial?.location ?? '');
    _languageController = TextEditingController(text: initial?.language ?? '');
    _bioController = TextEditingController(text: initial?.bio ?? '');
  }

  @override
  void dispose() {
    _photoUrlController.dispose();
    _skillController.dispose();
    _experienceController.dispose();
    _locationController.dispose();
    _languageController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  String? _requiredText(String? value, String label) {
    if ((value?.trim() ?? '').isEmpty) {
      return 'Please enter $label';
    }
    return null;
  }

  String? _validateExperience(String? value) {
    final parsed = int.tryParse((value ?? '').trim());
    if (parsed == null || parsed < 0 || parsed > 99) {
      return 'Enter years of experience (0–99)';
    }
    return null;
  }

  String? _validateBio(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.length < 15) {
      return 'Write a short biography (at least 15 characters)';
    }
    return null;
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    final customUrl = _photoUrlController.text.trim();
    final profile = ArtisanProfile(
      photoSource: customUrl.isNotEmpty ? customUrl : _selectedPhotoSource,
      traditionalSkill: _skillController.text.trim(),
      experienceYears: int.parse(_experienceController.text.trim()),
      location: _locationController.text.trim(),
      language: _languageController.text.trim(),
      bio: _bioController.text.trim(),
      updatedAt: DateTime.now().toUtc(),
    );
    widget.onSaved(profile);
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  IconData _iconForSource(String source) {
    for (final preset in _presets) {
      if (preset.key == source) {
        return preset.icon;
      }
    }
    return Icons.person_outline;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isEditing = widget.initialProfile != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Artisan Profile' : 'Create Artisan Profile'),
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
                      CircleAvatar(
                        radius: 44,
                        backgroundColor: colors.primary.withValues(alpha: 0.14),
                        child: Icon(
                          _iconForSource(_selectedPhotoSource),
                          size: 40,
                          color: colors.primary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Profile Photo',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Choose a craft emblem or enter a photo URL',
                        style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: _presets.map((preset) {
                    final selected = _selectedPhotoSource == preset.key &&
                        _photoUrlController.text.trim().isEmpty;
                    return ChoiceChip(
                      avatar: Icon(preset.icon, size: 18),
                      label: Text(preset.label),
                      selected: selected,
                      onSelected: (_) {
                        setState(() {
                          _selectedPhotoSource = preset.key;
                          _photoUrlController.clear();
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _photoUrlController,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Photo URL or Path (Optional)',
                    hintText: 'https://example.com/artisan-photo.jpg',
                    prefixIcon: Icon(Icons.photo_camera_outlined),
                  ),
                ),
                const TempleBorderDivider(verticalPadding: 16),
                HeritageCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _skillController,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          labelText: 'Traditional Skill',
                          hintText: 'e.g., Kanchipuram Silk Weaving',
                          prefixIcon: Icon(Icons.handyman_outlined),
                        ),
                        validator: (v) => _requiredText(v, 'your traditional skill'),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _experienceController,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          labelText: 'Experience (Years)',
                          hintText: 'e.g., 12',
                          prefixIcon: Icon(Icons.workspace_premium_outlined),
                        ),
                        validator: _validateExperience,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _locationController,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          labelText: 'Location',
                          hintText: 'e.g., Kanchipuram, Tamil Nadu',
                          prefixIcon: Icon(Icons.location_on_outlined),
                        ),
                        validator: (v) => _requiredText(v, 'your location'),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _languageController,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          labelText: 'Language',
                          hintText: 'e.g., Tamil, English',
                          prefixIcon: Icon(Icons.translate_outlined),
                        ),
                        validator: (v) => _requiredText(v, 'your language'),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _bioController,
                        minLines: 3,
                        maxLines: 5,
                        textInputAction: TextInputAction.done,
                        decoration: const InputDecoration(
                          labelText: 'Short Biography',
                          hintText: 'Share your heritage journey and craft style...',
                          alignLabelWithHint: true,
                          prefixIcon: Icon(Icons.edit_note_outlined),
                        ),
                        validator: _validateBio,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _save,
                    icon: const Icon(Icons.save_outlined),
                    label: Text(isEditing ? 'Save Changes' : 'Save Artisan Profile'),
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

class _AvatarPreset {
  const _AvatarPreset(this.key, this.label, this.icon);

  final String key;
  final String label;
  final IconData icon;
}
