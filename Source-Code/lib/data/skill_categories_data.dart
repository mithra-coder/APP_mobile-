import '../models/skill_category.dart';

/// Curated offline directory of traditional skill categories and artisans.
abstract final class SkillCategoriesData {
  static const List<SkillCategory> categories = [
    SkillCategory(
      id: 'pottery',
      name: 'Pottery',
      description:
          'Hand-thrown terracotta vessels, water pots, and festive clay lamps shaped on traditional wheels.',
      artisans: [
        SkillArtisan(
          name: 'Muthuvel Pillai',
          skill: 'Terracotta Pottery',
          experienceYears: 22,
          location: 'Vilacheri, Madurai',
          language: 'Tamil',
          bio:
              'Shapes eco-friendly clay cookware, oil lamps, and decorative village horse figurines using natural river clay.',
        ),
        SkillArtisan(
          name: 'Rekha Kumari',
          skill: 'Black Clay Pottery',
          experienceYears: 14,
          location: 'Azamgarh, Uttar Pradesh',
          language: 'Hindi',
          bio:
              'Specializes in burnished black pottery inlaid with fine silver motifs inspired by floral heritage.',
        ),
      ],
    ),
    SkillCategory(
      id: 'weaving',
      name: 'Weaving',
      description:
          'Handloom silk and cotton textiles featuring temple borders, geometric patterns, and natural dyes.',
      artisans: [
        SkillArtisan(
          name: 'Kala Devi',
          skill: 'Kanchipuram Silk Weaving',
          experienceYears: 18,
          location: 'Kanchipuram, Tamil Nadu',
          language: 'Tamil, English',
          bio:
              'Third-generation weaver crafting handwoven mulberry silk sarees with classic korvai temple borders.',
        ),
        SkillArtisan(
          name: 'Raghavendra Rao',
          skill: 'Ikat Cotton Weaving',
          experienceYears: 15,
          location: 'Pochampally, Telangana',
          language: 'Telugu, Hindi',
          bio:
              'Masters resist-dyed warp and weft patterns to create breathable handloom cotton fabrics.',
        ),
      ],
    ),
    SkillCategory(
      id: 'wood-carving',
      name: 'Wood Carving',
      description:
          'Intricate floral panels, temple pillars, and heirloom figurines sculpted from seasoned teak and rosewood.',
      artisans: [
        SkillArtisan(
          name: 'Senthil Nathan',
          skill: 'Chettinad Wood Carving',
          experienceYears: 20,
          location: 'Karaikudi, Tamil Nadu',
          language: 'Tamil',
          bio:
              'Carves ornamental doorway lintels and traditional peacock brackets with fine chisels and natural oils.',
        ),
        SkillArtisan(
          name: 'Mohan Lal Sharma',
          skill: 'Sandalwood & Teak Relief',
          experienceYears: 16,
          location: 'Jaipur, Rajasthan',
          language: 'Hindi, English',
          bio:
              'Creates lattice screens and storytelling wall panels passed down through four generations.',
        ),
      ],
    ),
    SkillCategory(
      id: 'traditional-painting',
      name: 'Traditional Painting',
      description:
          'Classical art styles celebrated for natural mineral pigments, gold leaf accents, and storytelling motifs.',
      artisans: [
        SkillArtisan(
          name: 'Lakshmi Narayanan',
          skill: 'Tanjore Painting',
          experienceYears: 19,
          location: 'Thanjavur, Tamil Nadu',
          language: 'Tamil, English',
          bio:
              'Produces classical relief paintings finished with 22-karat gold foil and natural stone colors.',
        ),
        SkillArtisan(
          name: 'Sunita Jha',
          skill: 'Madhubani Folk Art',
          experienceYears: 12,
          location: 'Madhubani, Bihar',
          language: 'Maithili, Hindi',
          bio:
              'Paints nature and festival narratives with bamboo nibs and handmade plant-based pigments.',
        ),
      ],
    ),
    SkillCategory(
      id: 'embroidery',
      name: 'Embroidery',
      description:
          'Detailed needlework traditions including zari, mirror work, chikankari, and geometric tribal stitches.',
      artisans: [
        SkillArtisan(
          name: 'Meena Ben',
          skill: 'Kutch Mirror Embroidery',
          experienceYears: 17,
          location: 'Bhuj, Gujarat',
          language: 'Gujarati, Hindi',
          bio:
              'Stitches vibrant geometric borders using fine cotton thread and hand-cut mirrors.',
        ),
        SkillArtisan(
          name: 'Ananya Sen',
          skill: 'Kantha Stitch Embroidery',
          experienceYears: 11,
          location: 'Shantiniketan, West Bengal',
          language: 'Bengali, English',
          bio:
              'Transforms soft layered cotton into storytelling quilts and shawls using rhythmic running stitches.',
        ),
      ],
    ),
  ];
}
