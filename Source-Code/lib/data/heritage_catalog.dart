import '../models/bridge_item.dart';

/// Curated offline-first starter entries celebrating Indian traditional heritage.
abstract final class HeritageCatalog {
  static const List<String> categories = [
    'Traditions',
    'Crafts',
    'Festivals',
    'Wisdom',
  ];

  static final List<BridgeItem> items = [
    BridgeItem(
      id: 'kolam-rangoli',
      title: 'Kolam & Rangoli',
      category: 'Traditions',
      summary:
          'Geometric threshold art drawn each dawn with rice flour to welcome prosperity, harmony, and nature.',
      createdAt: DateTime.utc(2026, 12, 31),
    ),
    BridgeItem(
      id: 'kanchipuram-weaves',
      title: 'Kanchipuram Silk Weaves',
      category: 'Crafts',
      summary:
          'Handwoven mulberry silk adorned with temple borders, peacock motifs, and pure zari craftsmanship.',
      createdAt: DateTime.utc(2026, 12, 31),
    ),
    BridgeItem(
      id: 'tanjore-painting',
      title: 'Tanjore Heritage Painting',
      category: 'Crafts',
      summary:
          'Classical South Indian art known for rich natural pigments, embossed relief work, and luminous gold foil.',
      createdAt: DateTime.utc(2026, 12, 31),
    ),
    BridgeItem(
      id: 'pongal-harvest',
      title: 'Pongal Harvest Festival',
      category: 'Festivals',
      summary:
          'A four-day celebration of gratitude to the sun, rain, soil, and cattle marking the abundant harvest.',
      createdAt: DateTime.utc(2026, 12, 31),
    ),
    BridgeItem(
      id: 'diwali-lamps',
      title: 'Deepam & Clay Lamps',
      category: 'Festivals',
      summary:
          'Rows of earthen diyas lit with sesame oil to brighten courtyards and symbolize clarity over darkness.',
      createdAt: DateTime.utc(2026, 12, 31),
    ),
    BridgeItem(
      id: 'classical-ragas',
      title: 'Classical Ragas & Rhythm',
      category: 'Wisdom',
      summary:
          'Timeless melodic frameworks shaped around seasons, hours of the day, and mindful listening.',
      createdAt: DateTime.utc(2026, 12, 31),
    ),
  ];
}
