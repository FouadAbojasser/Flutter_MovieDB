import 'package:tmdb/model/genre_response.dart';
import 'package:tmdb/repository/repository.dart';
import 'package:rxdart/rxdart.dart';

class GenresListBloc {
  final MovieRepository _repository;
  final BehaviorSubject<GenreResponse> _subject;

  GenresListBloc({MovieRepository? repository})
      : _repository = repository ?? MovieRepository(),
        _subject = BehaviorSubject<GenreResponse>();

  Future<void> getGenres() async {
    try {
      final response = await _repository.getGenres();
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

  BehaviorSubject<GenreResponse> get subject => _subject;
}

// Singleton instance of GenresListBloc
final genresBloc = GenresListBloc();