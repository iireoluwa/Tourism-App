import '../models/country_story.dart';

abstract interface class AiService {
  Future<CountryStory> generateCountryStory({required String countryName});
}
