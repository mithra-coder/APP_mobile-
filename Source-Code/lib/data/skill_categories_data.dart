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
          difficultyLevel: 'Beginner',
          history:
              'Rooted in ancient Sangam-era Tamil Nadu, terracotta pottery has served rural households for centuries as cool water storage, cooking vessels, and temple offerings.',
          requiredMaterials: [
            'Natural river clay',
            'Fine river sand',
            'Water bowl & sponge',
            'Potter wheel (manual or electric)',
            'Natural red ochre slip',
          ],
        ),
        SkillArtisan(
          name: 'Rekha Kumari',
          skill: 'Black Clay Pottery',
          experienceYears: 14,
          location: 'Azamgarh, Uttar Pradesh',
          language: 'Hindi',
          bio:
              'Specializes in burnished black pottery inlaid with fine silver motifs inspired by floral heritage.',
          difficultyLevel: 'Intermediate',
          history:
              'Nizamabad black pottery flourished in Uttar Pradesh through a unique smoke-firing process that gives clay a lustrous dark finish.',
          requiredMaterials: [
            'Fine black-firing clay',
            'Mustard oil & soot mixture',
            'Smooth burnishing pebble',
            'Carving stylus',
            'Tin/silver inlay powder',
          ],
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
          difficultyLevel: 'Advanced',
          history:
              'Celebrated for over 400 years, Kanchipuram weaving combines three-ply twisted mulberry silk with pure zari using the intricate korvai interlocking border technique.',
          requiredMaterials: [
            'Pure mulberry silk yarn',
            'Zari metallic thread',
            'Pit handloom & shuttle',
            'Jacquard punch cards',
            'Natural dye pigments',
          ],
        ),
        SkillArtisan(
          name: 'Raghavendra Rao',
          skill: 'Ikat Cotton Weaving',
          experienceYears: 15,
          location: 'Pochampally, Telangana',
          language: 'Telugu, Hindi',
          bio:
              'Masters resist-dyed warp and weft patterns to create breathable handloom cotton fabrics.',
          difficultyLevel: 'Intermediate',
          history:
              'Pochampally Ikat evolved along historic Deccan trade routes, where yarns are tie-dyed before weaving so geometric motifs emerge precisely on the loom.',
          requiredMaterials: [
            'Combed cotton yarn skeins',
            'Cotton tying threads for resist',
            'Natural indigo & madder dyes',
            'Wooden warping frame',
            'Handloom & reed',
          ],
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
          difficultyLevel: 'Advanced',
          history:
              'Developed for the grand courtyard mansions of Chettinad in the 19th century, this style blends Burmese teak durability with South Indian temple iconography.',
          requiredMaterials: [
            'Seasoned Burma teak block',
            'Assorted flat & gouge chisels',
            'Wooden mallet',
            'Graphite transfer paper',
            'Beeswax & linseed oil finish',
          ],
        ),
        SkillArtisan(
          name: 'Mohan Lal Sharma',
          skill: 'Sandalwood & Teak Relief',
          experienceYears: 16,
          location: 'Jaipur, Rajasthan',
          language: 'Hindi, English',
          bio:
              'Creates lattice screens and storytelling wall panels passed down through four generations.',
          difficultyLevel: 'Intermediate',
          history:
              'Rajasthan wood carving grew alongside royal haveli architecture, featuring delicate jali lattice work and botanical motifs carved in low relief.',
          requiredMaterials: [
            'Seasoned teak or sandalwood',
            'Fine carving knives',
            'Hand saw & rasps',
            'Sandpaper (medium to fine)',
            'Natural shellac polish',
          ],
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
          difficultyLevel: 'Advanced',
          history:
              'Originating in 16th-century Thanjavur under the Nayak and Maratha courts, Tanjore paintings are famed for rich colors, embossed gesso work, and radiant gold leaf.',
          requiredMaterials: [
            'Seasoned jackfruit wood board',
            'Unbleached cotton cloth',
            'Chalk powder & gum arabic (muk)',
            '22k gold foil sheets',
            'Natural mineral pigments',
          ],
        ),
        SkillArtisan(
          name: 'Sunita Jha',
          skill: 'Madhubani Folk Art',
          experienceYears: 12,
          location: 'Madhubani, Bihar',
          language: 'Maithili, Hindi',
          bio:
              'Paints nature and festival narratives with bamboo nibs and handmade plant-based pigments.',
          difficultyLevel: 'Beginner',
          history:
              'Born in the Mithila region of Bihar, Madhubani art was traditionally painted on mud walls during weddings and festivals using natural dyes from leaves and flowers.',
          requiredMaterials: [
            'Handmade cotton rag paper',
            'Bamboo twigs & fine brushes',
            'Lampblack & natural plant dyes',
            'Turmeric & indigo pigments',
            'Pencil for border grid',
          ],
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
          difficultyLevel: 'Intermediate',
          history:
              'Practiced by pastoral communities across the Kutch desert for generations, shisha (mirror) embroidery reflects light and turns everyday garments into heirloom textiles.',
          requiredMaterials: [
            'Handwoven cotton fabric',
            'Small shisha mirrors',
            'Vibrant embroidery skeins',
            'Wooden embroidery hoop',
            'Fine crewel needles',
          ],
        ),
        SkillArtisan(
          name: 'Ananya Sen',
          skill: 'Kantha Stitch Embroidery',
          experienceYears: 11,
          location: 'Shantiniketan, West Bengal',
          language: 'Bengali, English',
          bio:
              'Transforms soft layered cotton into storytelling quilts and shawls using rhythmic running stitches.',
          difficultyLevel: 'Beginner',
          history:
              'Kantha began in rural Bengal as an ingenious craft of repurposing soft old cotton sarees into warm quilts decorated with folk motifs and flowing running stitches.',
          requiredMaterials: [
            'Layered soft cotton cloth',
            'Mercerized cotton thread',
            'Sharp embroidery needle',
            'Fabric chalk pencil',
            'Small sharp scissors',
          ],
        ),
      ],
    ),
  ];
}
