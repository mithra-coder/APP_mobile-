/// Hands-on traditional skill activity with instructions, required materials,
/// and numbered step-by-step guidance for learners.
class LearningActivity {
  const LearningActivity({
    required this.id,
    required this.title,
    required this.category,
    required this.difficulty,
    required this.duration,
    required this.summary,
    required this.requiredMaterials,
    required this.steps,
  });

  final String id;
  final String title;
  final String category;
  final String difficulty;
  final String duration;
  final String summary;
  final List<String> requiredMaterials;
  final List<String> steps;
}
