import '../models/country_details.dart';
import 'country_repository.dart';

class FirestoreCountryRepository implements CountryRepository {
  const FirestoreCountryRepository();

  @override
  Future<CountryDetails?> getCountryDetails({required String countryKey}) async {
    return null;
  }

  @override
  Stream<CountryDetails?> watchCountryDetails({required String countryKey}) {
    return Stream.value(null);
  }
}
