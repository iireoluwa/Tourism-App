import '../models/country_details.dart';

abstract interface class CountryRepository {
  Future<CountryDetails?> getCountryDetails({required String countryKey});
  Stream<CountryDetails?> watchCountryDetails({required String countryKey});
}
