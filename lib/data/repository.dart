import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:superhero_app/core/api_config.dart';
import 'package:superhero_app/data/models/superhero_response.dart';

class Repository {
  Future<SuperheroResponse?> fetchSuperheroInfo(String name) async {
    final response = await http.get(
      Uri.parse("https://superheroapi.com/api/${ApiConfig.token}/search/$name"),
    );
    if (response.statusCode == 200) {
      var decodeJson = jsonDecode(response.body);
      SuperheroResponse superheroResponse = SuperheroResponse.fromJson(
        decodeJson,
      );
      return superheroResponse;
    } else {
      return null;
    }
  }
}
