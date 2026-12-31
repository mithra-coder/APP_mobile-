import '../models/library_entry.dart';

/// Curated offline Heritage Library covering traditional techniques, cultural
/// backgrounds, historical information, and preservation content.
abstract final class HeritageLibraryData {
  static const List<String> sections = [
    'Techniques',
    'Cultural Background',
    'History',
    'Preservation',
  ];

  static const List<LibraryEntry> entries = [
    LibraryEntry(
      id: 'tech-korvai',
      title: 'The Korvai Interlocking Loom Technique',
      section: 'Techniques',
      region: 'Kanchipuram, Tamil Nadu',
      summary:
          'How two weavers coordinate three shuttles to bind silk borders seamlessly without stitching.',
      content:
          'In the traditional korvai method, the body and border of a saree are woven simultaneously using separate weft shuttles. At every edge, the border thread interlocks with the body warp, producing a durable joint that will not fray even after decades of use.',
    ),
    LibraryEntry(
      id: 'tech-natural-dyes',
      title: 'Natural Pigments & Botanical Dyeing',
      section: 'Techniques',
      region: 'Pan-India',
      summary:
          'Extracting lasting hues from turmeric, indigo, madder root, and pomegranate rind.',
      content:
          'Before synthetic dyes, Indian textile and painting traditions relied on plant, mineral, and earth pigments. Natural mordants like alum and myrobalan help the color bond deeply to cotton and silk fibers while remaining gentle on the environment.',
    ),
    LibraryEntry(
      id: 'culture-kolam',
      title: 'Kolam as Daily Gratitude',
      section: 'Cultural Background',
      region: 'South India',
      summary:
          'The cultural meaning behind geometric rice-flour threshold drawings placed at sunrise.',
      content:
          'Drawn at the entrance of homes each morning, kolam welcomes guests and symbolizes harmony with nature. Using raw rice flour also nourishes ants and small birds, turning daily artistry into a quiet act of generosity.',
    ),
    LibraryEntry(
      id: 'culture-festivals',
      title: 'Harvest Festivals & Craft Traditions',
      section: 'Cultural Background',
      region: 'Tamil Nadu & Bihar',
      summary:
          'How Pongal, Makar Sankranti, and Deepavali sustain pottery, weaving, and folk painting.',
      content:
          'Seasonal festivals create vital rhythms for traditional crafts: fresh terracotta pots for Pongal boiling, earthen diyas for Deepavali courtyards, and new wall paintings for harvest celebrations.',
    ),
    LibraryEntry(
      id: 'history-tanjore',
      title: 'Origins of Tanjore Painting',
      section: 'History',
      region: 'Thanjavur, Tamil Nadu',
      summary:
          'From 16th-century Nayak and Maratha royal courts to enduring heirloom art.',
      content:
          'Tanjore painting evolved as a devotional art form combining wooden panels, embossed chalk paste (gesso), natural mineral colors, and pure gold foil. Its luminous surfaces were designed to glow softly under oil lamps in temples and homes.',
    ),
    LibraryEntry(
      id: 'history-terracotta',
      title: 'Terracotta Through the Ages',
      section: 'History',
      region: 'Indus Valley to Modern Villages',
      summary:
          'Over five thousand years of hand-thrown clay vessels, seals, and ritual sculptures.',
      content:
          'Excavations from ancient settlements reveal finely shaped terracotta storage jars, toys, and lamps. The same elemental partnership of clay, water, air, and kiln fire continues in rural potter clusters today.',
    ),
    LibraryEntry(
      id: 'preserve-archives',
      title: 'Documenting Endangered Oral Craft Knowledge',
      section: 'Preservation',
      region: 'Community-Led',
      summary:
          'Why recording step-by-step instructions, local terminology, and artisan stories matters.',
      content:
          'Many traditional techniques survive primarily through memory and family apprenticeship. Capturing tool names, material ratios, and step-by-step workflows in digital libraries ensures younger generations can learn and adapt them with respect.',
    ),
    LibraryEntry(
      id: 'preserve-mentorship',
      title: 'Sustaining Crafts Through Intergenerational Mentorship',
      section: 'Preservation',
      region: 'MarabuBridge Mission',
      summary:
          'Connecting master artisans directly with curious learners to keep living heritage active.',
      content:
          'A craft truly stays alive when it is practiced. Direct mentorship, hands-on workshops, and fair recognition of artisans turn passive appreciation into active stewardship for the future.',
    ),
  ];
}
