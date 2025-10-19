class Movie {
  final int id;
  final num popularity;
  final String title;
  final String? backPoster;
  final String? poster;
  final String overview;
  final double rating;

  const Movie({
    required this.id,
    required this.popularity,
    required this.title,
    this.backPoster,
    this.poster,
    required this.overview,
    required this.rating,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json["id"] as int,
      popularity: json["popularity"] as num,
      title: json["title"] as String,
      backPoster: json["backdrop_path"] as String?,
      poster: json["poster_path"] as String?,
      overview: json["overview"] as String,
      rating: (json["vote_average"] as num).toDouble(),
    );
  }
}
