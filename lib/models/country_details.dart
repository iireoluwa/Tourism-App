class CountrySectionContent {
  final String? text;
  final List<String> images;
  final List<String> items;

  const CountrySectionContent({
    required this.text,
    required this.images,
    required this.items,
  });

  factory CountrySectionContent.empty() => const CountrySectionContent(text: null, images: [], items: []);

  Map<String, dynamic> toJson() => {
        'text': text,
        'images': images,
        'items': items,
      };

  factory CountrySectionContent.fromJson(dynamic raw) {
    if (raw is String) {
      return CountrySectionContent(text: raw, images: const [], items: const []);
    }
    if (raw is List) {
      return CountrySectionContent(text: null, images: const [], items: raw.map((e) => e.toString()).toList(growable: false));
    }
    if (raw is Map) {
      final map = raw.cast<String, dynamic>();
      final text = map['text'] as String?;
      final images = ((map['images'] as List?) ?? const []).map((e) => e.toString()).toList(growable: false);
      final items = ((map['items'] as List?) ?? const []).map((e) => e.toString()).toList(growable: false);
      return CountrySectionContent(text: text, images: images, items: items);
    }
    return CountrySectionContent.empty();
  }
}

class CountryDetails {
  final String id;
  final String name;
  final String? flagUrl;
  final String? continent;

  final CountrySectionContent history;
  final CountrySectionContent culture;
  final CountrySectionContent language;
  final CountrySectionContent food;
  final CountrySectionContent fashion;
  final CountrySectionContent touristSites;
  final CountrySectionContent immigrationPolicies;
  final CountrySectionContent localLogistics;
  final CountrySectionContent hotelsHousing;
  final CountrySectionContent educationSystem;

  const CountryDetails({
    required this.id,
    required this.name,
    required this.flagUrl,
    required this.continent,
    required this.history,
    required this.culture,
    required this.language,
    required this.food,
    required this.fashion,
    required this.touristSites,
    required this.immigrationPolicies,
    required this.localLogistics,
    required this.hotelsHousing,
    required this.educationSystem,
  });

  factory CountryDetails.empty({required String id, required String name}) {
    final empty = CountrySectionContent.empty();
    return CountryDetails(
      id: id,
      name: name,
      flagUrl: null,
      continent: null,
      history: empty,
      culture: empty,
      language: empty,
      food: empty,
      fashion: empty,
      touristSites: empty,
      immigrationPolicies: empty,
      localLogistics: empty,
      hotelsHousing: empty,
      educationSystem: empty,
    );
  }

  factory CountryDetails.fromMap(String id, Map<String, dynamic> json) {
    return CountryDetails(
      id: id,
      name: (json['name'] as String?) ?? '',
      flagUrl: json['flagUrl'] as String?,
      continent: json['continent'] as String?,
      history: CountrySectionContent.fromJson(json['history']),
      culture: CountrySectionContent.fromJson(json['culture']),
      language: CountrySectionContent.fromJson(json['language']),
      food: CountrySectionContent.fromJson(json['food']),
      fashion: CountrySectionContent.fromJson(json['fashion']),
      touristSites: CountrySectionContent.fromJson(json['touristSites']),
      immigrationPolicies: CountrySectionContent.fromJson(json['immigrationPolicies']),
      localLogistics: CountrySectionContent.fromJson(json['localLogistics']),
      hotelsHousing: CountrySectionContent.fromJson(json['hotelsHousing']),
      educationSystem: CountrySectionContent.fromJson(json['educationSystem']),
    );
  }
}
