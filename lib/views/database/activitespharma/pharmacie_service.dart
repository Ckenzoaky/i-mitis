import 'dart:convert';
import 'package:http/http.dart' as http;

class PharmacieService {
  static const String apiUrl = 'https://overpass-api.de/api/interpreter';

  Future<List<Map<String, dynamic>>> getPharmacies() async {
    const query = '''
      [out:json][timeout:90];
      area["ISO3166-1"="GA"]->.gabon;
      nwr["amenity"="pharmacy"](area.gabon);
      out center tags;
    ''';

    try {
      final response = await http
          .post(
            Uri.parse(apiUrl),

            headers: {
              'Accept': 'application/json',
              'Content-Type': 'application/x-www-form-urlencoded',

              // Identifie ton application
              'User-Agent':
                  'PharmaciesDuGabon/1.0 (contact: ckenzogaming@gmail.com)',
            },

            body: {'data': query},
          )
          .timeout(const Duration(seconds: 120));

      if (response.statusCode != 200) {
        throw Exception(
          'Erreur HTTP ${response.statusCode}: '
          '${response.body.substring(0, response.body.length > 300 ? 300 : response.body.length)}',
        );
      }

      final data = jsonDecode(response.body);

      final List elements = data['elements'];

      return elements.map<Map<String, dynamic>>((item) {
        final tags = item['tags'] ?? {};
        final position = item['start'] ?? item;

        return {
          'id': item['id'].toString(),
          'nom': tags['name'] ?? 'Indisponible',
          'adresse':
              tags['addr:street'] ?? tags['addr:suburb'] ?? 'Indisponible',
          'ville': tags['addr:city'] ?? tags['addr:town'] ?? 'Indisponible',
          'telephone': tags['phone'] ?? tags['contact:phone'] ?? 'Indisponible',
          'horaires': tags['opening_hours'] ?? 'Indisponible',
          'latitude': position['lat'],
          'longitude': position['lon'],
          'de_garde': tags['garde'] == 'yes'|| tags['on_duty'] == 'yes',
        };
      }).toList();
    } catch (e) {
      throw Exception('Chargement des pharmacies impossible : $e');
    }
  }
}
