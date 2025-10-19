import 'package:tmdb/model/cast_response.dart';
import 'package:tmdb/model/genre_response.dart';
import 'package:tmdb/model/movie_detail_response.dart';
import 'package:tmdb/model/movie_response.dart';
import 'package:dio/dio.dart';
import 'package:tmdb/model/person_response.dart';
import 'package:tmdb/model/video_response.dart';

class MovieRepository {
  static const String _apiKey = "6089923063a7a1afb6c36a9a6805ef85";
  static const String _mainUrl = "https://api.themoviedb.org/3";
  final Dio _dio = Dio();

  // URL Endpoints
  final String _getPopularUrl = '$_mainUrl/movie/top_rated';
  final String _getMoviesUrl = '$_mainUrl/discover/movie';
  final String _getPlayingUrl = '$_mainUrl/movie/now_playing';
  final String _getGenresUrl = "$_mainUrl/genre/movie/list";
  final String _getPersonsUrl = "$_mainUrl/trending/person/week";
  final String _movieUrl = "$_mainUrl/movie";

  // Method to handle errors
  String _handleError(dynamic error) {
    return error.toString();
  }

  Future<MovieResponse> getMovies() async {
    return await _fetchMovies(url: _getPopularUrl);
  }

  Future<MovieResponse> getPlayingMovies() async {
    return await _fetchMovies(url: _getPlayingUrl);
  }

  Future<MovieResponse> _fetchMovies({required String url}) async {
    final params = {
      "api_key": _apiKey,
      "language": "en-US",
      "page": 1,
    };

    try {
      Response response = await _dio.get(url, queryParameters: params);
      return MovieResponse.fromJson(response.data);
    } catch (error) {
      return MovieResponse.withError(_handleError(error));
    }
  }

  Future<GenreResponse> getGenres() async {
    final params = {
      "api_key": _apiKey,
      "language": "en-US",
    };
    try {
      Response response = await _dio.get(_getGenresUrl, queryParameters: params);
      return GenreResponse.fromJson(response.data);
    } catch (error) {
      return GenreResponse.withError(_handleError(error));
    }
  }

  Future<PersonResponse> getPersons() async {
    final params = {"api_key": _apiKey};
    try {
      Response response = await _dio.get(_getPersonsUrl, queryParameters: params);
      return PersonResponse.fromJson(response.data);
    } catch (error) {
      return PersonResponse.withError(_handleError(error));
    }
  }

  Future<MovieResponse> getMovieByGenre(int id) async {
    final params = {
      "api_key": _apiKey,
      "language": "en-US",
      "page": 1,
      "with_genres": id,
    };
    try {
      Response response = await _dio.get(_getMoviesUrl, queryParameters: params);
      return MovieResponse.fromJson(response.data);
    } catch (error) {
      return MovieResponse.withError(_handleError(error));
    }
  }

  Future<MovieDetailResponse> getMovieDetail(int id) async {
    final params = {
      "api_key": _apiKey,
      "language": "en-US",
    };
    try {
      Response response = await _dio.get("$_movieUrl/$id", queryParameters: params);
      return MovieDetailResponse.fromJson(response.data);
    } catch (error) {
      return MovieDetailResponse.withError(_handleError(error));
    }
  }

  Future<VideoResponse> getMovieVideos(int id) async {
    final params = {
      "api_key": _apiKey,
      "language": "en-US",
    };
    try {
      Response response = await _dio.get("$_movieUrl/$id/videos", queryParameters: params);
      return VideoResponse.fromJson(response.data);
    } catch (error) {
      return VideoResponse.withError(_handleError(error));
    }
  }

  Future<MovieResponse> getSimilarMovies(int id) async {
    final params = {
      "api_key": _apiKey,
      "language": "en-US",
    };
    try {
      Response response = await _dio.get("$_movieUrl/$id/similar", queryParameters: params);
      return MovieResponse.fromJson(response.data);
    } catch (error) {
      return MovieResponse.withError(_handleError(error));
    }
  }

  Future<CastResponse> getCasts(int id) async {
    final params = {
      "api_key": _apiKey,
      "language": "en-US",
    };
    try {
      Response response = await _dio.get("$_movieUrl/$id/credits", queryParameters: params);
      return CastResponse.fromJson(response.data);
    } catch (error) {
      return CastResponse.withError(_handleError(error));
    }
  }
}
