import 'package:tmdb/model/movie_response.dart';
import 'package:tmdb/repository/repository.dart';
import 'package:rxdart/rxdart.dart';

class MoviesListBloc {
  final MovieRepository _repository;
  final BehaviorSubject<MovieResponse> _subject;

  MoviesListBloc({MovieRepository? repository})
      : _repository = repository ?? MovieRepository(),
        _subject = BehaviorSubject<MovieResponse>();

  Future<void> getMovies() async {
    try {
      final response = await _repository.getMovies();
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

  BehaviorSubject<MovieResponse> get subject => _subject;
}

// Singleton instance of MoviesListBloc
final moviesBloc = MoviesListBloc();
