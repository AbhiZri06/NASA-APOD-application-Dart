import 'dart:convert';
import 'package:http/http.dart' as http;

class NasaService {
  static const String _apiKey = 'DEMO_KEY';
  static const String _url =
      'https://api.nasa.gov/planetary/apod?api_key=$_apiKey';

  static Future<Map<String, dynamic>> fetchApod() async {
    final response = await http.get(Uri.parse(_url));

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load NASA APOD');
    }
  }
}
