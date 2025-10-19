import 'package:tmdb/model/company.dart';
import 'package:tmdb/model/genre.dart';

class MovieDetail {
  final int id;
  final bool adult;
  final int budget;
  final List<Genre> genres;
  final List<Company> companies;
  final String releaseDate;
  final int runtime;

  const MovieDetail({
    required this.id,
    required this.adult,
    required this.budget,
    required this.genres,
    required this.companies,
    required this.releaseDate,
    required this.runtime,
  });

  factory MovieDetail.fromJson(Map<String, dynamic> json) {
    return MovieDetail(
      id: json["id"] as int,
      adult: json["adult"] as bool,
      budget: json["budget"] as int,
      genres: (json["genres"] as List<dynamic>)
          .map((e) => Genre.fromJson(e as Map<String, dynamic>))
          .toList(),
      companies: (json["production_companies"] as List<dynamic>)
          .map((e) => Company.fromJson(e as Map<String, dynamic>))
          .toList(),
      releaseDate: json["release_date"] as String,
      runtime: json["runtime"] as int,
    );
  }
}
