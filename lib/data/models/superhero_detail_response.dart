import 'package:superhero_app/data/models/superhero_stats_response.dart';

class SuperheroDetailResponse {
  final String id;
  final String name;
  final String url;
  final String realName;
  final String placeOfBirth;
  final String ocupation;
  final String family;
  final SuperheroStatsResponse statsResponse;
  SuperheroDetailResponse({
    required this.id,
    required this.name,
    required this.url,
    required this.realName,
    required this.placeOfBirth,
    required this.ocupation,
    required this.family,
    required this.statsResponse,
  });

  factory SuperheroDetailResponse.fromJson(Map<String, dynamic> json) {
    return SuperheroDetailResponse(
      id: json["id"],
      name: json["name"],
      url: json["image"]["url"],
      realName: json["biography"]["full-name"],
      placeOfBirth: json["biography"]["place-of-birth"],
      ocupation: json["work"]["occupation"],
      family: json["connections"]["relatives"],
      statsResponse: SuperheroStatsResponse.fromJson(json["powerstats"]),
    );
  }
}
