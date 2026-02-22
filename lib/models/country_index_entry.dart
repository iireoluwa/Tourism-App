class CountryIndexEntry {
  final String id;
  final String name;
  final String? flagUrl;
  final String? continent;

  const CountryIndexEntry({
    required this.id,
    required this.name,
    required this.flagUrl,
    required this.continent,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'flagUrl': flagUrl,
        'continent': continent,
      };

  factory CountryIndexEntry.fromJson(Map<String, dynamic> json) {
    return CountryIndexEntry(
      id: (json['id'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      flagUrl: json['flagUrl'] as String?,
      continent: json['continent'] as String?,
    );
  }
}
