
import 'package:tmdb/model/movie_response.dart';
import 'package:tmdb/repository/repository.dart';
import 'package:rxdart/rxdart.dart';

class MoviesListByGenreBloc {
  final MovieRepository _repository;
  final BehaviorSubject<MovieResponse> _subject;

  MoviesListByGenreBloc({MovieRepository? repository})
      : _repository = repository ?? MovieRepository(),
        _subject = BehaviorSubject<MovieResponse>();

  Future<void> getMoviesByGenre(int id) async {
    try {
      final response = await _repository.getMovieByGenre(id);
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

// Singleton instance of MoviesListByGenreBloc
final moviesByGenreBloc = MoviesListByGenreBloc();
