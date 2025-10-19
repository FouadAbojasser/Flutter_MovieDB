import 'package:tmdb/model/genre.dart';

class GenreResponse {
  final List<Genre> genres;
  final String? error;

  const GenreResponse({
    required this.genres,
    this.error,
  });

  factory GenreResponse.fromJson(Map<String, dynamic> json) {
    return GenreResponse(
      genres: (json["genres"] as List<dynamic>)
          .map((item) => Genre.fromJson(item as Map<String, dynamic>))
          .toList(),
      error: "",
    );
  }

  factory GenreResponse.withError(String errorValue) {
    return GenreResponse(
      genres: const [],
      error: errorValue,
    );
  }
}
