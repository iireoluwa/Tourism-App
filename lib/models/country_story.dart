class CountryStory {
  final String countryName;
  final String overview;
  final List<String> didYouKnow;
  final List<String> etiquette;
  final List<String> foods;
  final List<String> landmarks;

  const CountryStory({
    required this.countryName,
    required this.overview,
    required this.didYouKnow,
    required this.etiquette,
    required this.foods,
    required this.landmarks,
  });

  Map<String, dynamic> toJson() => {
        'countryName': countryName,
        'overview': overview,
        'didYouKnow': didYouKnow,
        'etiquette': etiquette,
        'foods': foods,
        'landmarks': landmarks,
      };

  factory CountryStory.fromJson(Map<String, dynamic> json) {
    return CountryStory(
      countryName: (json['countryName'] as String?) ?? '',
      overview: (json['overview'] as String?) ?? '',
      didYouKnow: ((json['didYouKnow'] as List?) ?? const []).cast<String>(),
      etiquette: ((json['etiquette'] as List?) ?? const []).cast<String>(),
      foods: ((json['foods'] as List?) ?? const []).cast<String>(),
      landmarks: ((json['landmarks'] as List?) ?? const []).cast<String>(),
    );
  }
}
