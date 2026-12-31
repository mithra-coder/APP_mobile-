/// Artisan featured within a traditional skill category.
class SkillArtisan {
  const SkillArtisan({
    required this.name,
    required this.skill,
    required this.experienceYears,
    required this.location,
    required this.language,
    required this.bio,
    this.history = '',
    this.requiredMaterials = const [],
    this.difficultyLevel = 'Intermediate',
  });

  final String name;
  final String skill;
  final int experienceYears;
  final String location;
  final String language;
  final String bio;
  final String history;
  final List<String> requiredMaterials;
  final String difficultyLevel;
}

/// A traditional craft / skill category with its associated artisans.
class SkillCategory {
  const SkillCategory({
    required this.id,
    required this.name,
    required this.description,
    required this.artisans,
  });

  final String id;
  final String name;
  final String description;
  final List<SkillArtisan> artisans;
}
