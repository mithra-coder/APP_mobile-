import '../models/learning_activity.dart';

/// Curated offline hands-on learning activities for MarabuBridge learners.
abstract final class LearningActivitiesData {
  static const List<LearningActivity> activities = [
    LearningActivity(
      id: 'clay-diya',
      title: 'Hand-Pinch a Terracotta Diya',
      category: 'Pottery',
      difficulty: 'Beginner',
      duration: '35 mins',
      summary:
          'Shape a classic festive earthen oil lamp using traditional hand-pinching techniques—no potter wheel required.',
      requiredMaterials: [
        'Soft natural clay (handful)',
        'Small bowl of water',
        'Smooth cloth or newspaper',
        'Toothpick or wooden skewer for patterns',
      ],
      steps: [
        'Knead the clay with a few drops of water until it feels soft and smooth.',
        'Roll the clay between your palms to form an even sphere.',
        'Press your thumb gently into the center and pinch outward to create a shallow bowl.',
        'Form a small spout on one rim edge using your thumb and index finger.',
        'Carve simple lotus-petal grooves along the outer rim with a wooden skewer.',
        'Air-dry the diya in the shade for 24–48 hours before lighting with sesame oil.',
      ],
    ),
    LearningActivity(
      id: 'pulli-kolam',
      title: 'Draw a 5×5 Pulli Kolam',
      category: 'Traditions',
      difficulty: 'Beginner',
      duration: '20 mins',
      summary:
          'Practice the dawn threshold art of connecting geometric dots into symmetrical continuous loops.',
      requiredMaterials: [
        'Rice flour or white chalk powder',
        'Flat tray or dark slate sheet',
        'Small bowl for flour',
        'Damp cloth to clear and retry',
      ],
      steps: [
        'Place a neat 5×5 grid of evenly spaced dots on the surface.',
        'Keep the flour between your thumb and forefinger to draw steady lines.',
        'Start around the center dot and trace a smooth diamond loop.',
        'Mirror curved loops around the four surrounding dot clusters.',
        'Close every line cleanly back to the starting point without breaking symmetry.',
        'Finish with a small pinch of turmeric or marigold dot at the center.',
      ],
    ),
    LearningActivity(
      id: 'kantha-bookmark',
      title: 'Stitch a Kantha Running-Stitch Bookmark',
      category: 'Embroidery',
      difficulty: 'Intermediate',
      duration: '45 mins',
      summary:
          'Create a warm hand-stitched textile bookmark using rhythmic Kantha running stitches inspired by Bengal heritage.',
      requiredMaterials: [
        'Two layered cotton cloth strips (6×18 cm)',
        'Bright cotton embroidery thread',
        'Sharp embroidery needle',
        'Fabric chalk pencil & scissors',
      ],
      steps: [
        'Place the two cotton strips together and lightly sketch horizontal guide lines.',
        'Thread the needle and knot the end securely inside the cloth layers.',
        'Stitch even, rhythmic running stitches along each guide line.',
        'Keep gentle tension so the fabric shows the signature soft ripple texture.',
        'Add a contrasting diamond border around the edges for durability.',
        'Tie off the thread cleanly between the layers and trim the loose ends.',
      ],
    ),
  ];
}
