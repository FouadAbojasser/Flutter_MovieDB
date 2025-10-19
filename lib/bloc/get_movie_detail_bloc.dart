import 'package:tmdb/model/movie_detail_response.dart';
import 'package:tmdb/repository/repository.dart';
import 'package:rxdart/rxdart.dart';

class MovieDetailBloc {
  final MovieRepository _repository;
  final BehaviorSubject<MovieDetailResponse> _subject;

  MovieDetailBloc({MovieRepository? repository})
      : _repository = repository ?? MovieRepository(),
        _subject = BehaviorSubject<MovieDetailResponse>();

  Future<void> getMovieDetail(int id) async {
    try {
      final response = await _repository.getMovieDetail(id);
      _subject.sink.add(response);
    } catch (e) {
      _subject.sink.addError(e);
    }
  }

  Future<void> drainStream() async {
    await _subject.drain();
  }

  Future<void> dispose() async {
    await drainStream();
    await _subject.close();
  }

  BehaviorSubject<MovieDetailResponse> get subject => _subject;
}

// Singleton instance of MovieDetailBloc
final movieDetailBloc = MovieDetailBloc();
