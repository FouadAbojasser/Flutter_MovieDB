import 'package:tmdb/model/movie.dart';

class MovieResponse {
  final List<Movie> movies;
  final String error;

  const MovieResponse({
    required this.movies,
    required this.error,
  });

  factory MovieResponse.fromJson(Map<String, dynamic> json) {
    return MovieResponse(
      movies: (json["results"] as List<dynamic>)
          .map((item) => Movie.fromJson(item))
          .toList(),
      error: "",
    );
  }

  factory MovieResponse.withError(String errorValue) {
    return MovieResponse(
      movies: [],
      error: errorValue,
    );
  }
}
