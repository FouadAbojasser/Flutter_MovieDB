import 'package:tmdb/model/movie_detail.dart';

class MovieDetailResponse {
  final MovieDetail? movieDetail;
  final String error;

  const MovieDetailResponse({
    required this.movieDetail,
    required this.error,
  });

  factory MovieDetailResponse.fromJson(Map<String, dynamic> json) {
    return MovieDetailResponse(
      movieDetail: MovieDetail.fromJson(json),
      error: "",
    );
  }

  factory MovieDetailResponse.withError(String errorValue) {
    return MovieDetailResponse(
      movieDetail: null,
      error: errorValue,
    );
  }
}
