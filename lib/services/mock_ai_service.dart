import 'dart:math';

import '../models/country_story.dart';
import 'ai_service.dart';

class MockAiService implements AiService {
  final Random _rng;

  MockAiService({int? seed}) : _rng = Random(seed);

  @override
  Future<CountryStory> generateCountryStory({required String countryName}) async {
    final int localSeed = countryName.toLowerCase().codeUnits.fold(0, (a, b) => a + b);
    final Random r = Random(localSeed ^ _rng.nextInt(1 << 31));

    String pick(List<String> items) => items[r.nextInt(items.length)];

    final overviews = <String>[
      '$countryName is a place where geography, history, and everyday life layer into a distinct rhythm—best discovered slowly, neighborhood by neighborhood.',
      'In $countryName, modern life often sits beside deep traditions. A good trip feels like a series of small, meaningful discoveries.',
      '$countryName is known for its contrasts: iconic highlights on the surface, and local details that reward curiosity beneath.',
    ];

    final didYouKnowPool = <String>[
      'Many everyday customs here are shaped as much by climate and landscape as by history.',
      'Local architecture often tells a story of trade, migration, and changing empires.',
      'The calendar is full of regional festivals—some centuries old, some newly reinvented.',
      'Food culture is frequently tied to seasonal ingredients and family-run traditions.',
      'Public spaces are designed for lingering: markets, promenades, courtyards, and squares.',
    ];

    final etiquettePool = <String>[
      'Start with a polite greeting before asking questions; it changes the tone instantly.',
      'Watch how locals queue, cross streets, and use public space—mirroring helps you blend in.',
      'When in doubt, keep your voice a touch lower indoors and on public transit.',
      'In restaurants, take your time; rushing can feel out of place in many regions.',
      'Ask before photographing people or religious/cultural sites, especially during ceremonies.',
    ];

    final foodPool = <String>[
      'Try a market breakfast: something baked, something seasonal, and a strong local drink.',
      'Look for a regional specialty dish; it’s often better than the “tourist-famous” option.',
      'Sample street food where lines are long and turnover is fast.',
      'Ask for the house recommendation—family-run places usually have a proud signature dish.',
      'Pair one traditional dish with one modern reinterpretation for balance.',
    ];

    final landmarksPool = <String>[
      'A main square or central market—perfect for orientation and people-watching.',
      'A national museum for context; then revisit the city with fresh eyes.',
      'A historic old town district in the early morning for calmer streets and softer light.',
      'A viewpoint (hill, tower, skyline spot) near sunset for the “big picture” moment.',
      'A local neighborhood café street where daily life is the attraction.',
    ];

    List<String> pickMany(List<String> pool, int count) {
      final copy = [...pool]..shuffle(r);
      return copy.take(count).toList(growable: false);
    }

    return CountryStory(
      countryName: countryName,
      overview: pick(overviews),
      didYouKnow: pickMany(didYouKnowPool, 4),
      etiquette: pickMany(etiquettePool, 4),
      foods: pickMany(foodPool, 5),
      landmarks: pickMany(landmarksPool, 5),
    );
  }
}
