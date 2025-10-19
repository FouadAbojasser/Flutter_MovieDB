
import 'package:tmdb/model/video_response.dart';
import 'package:tmdb/repository/repository.dart';
import 'package:rxdart/rxdart.dart';

class MovieVideosBloc {
  final MovieRepository _repository;
  final BehaviorSubject<VideoResponse> _subject;

  MovieVideosBloc({MovieRepository? repository})
      : _repository = repository ?? MovieRepository(),
        _subject = BehaviorSubject<VideoResponse>();

  Future<void> getMovieVideos(int id) async {
    try {
      final response = await _repository.getMovieVideos(id);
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

  BehaviorSubject<VideoResponse> get subject => _subject;
}

// Singleton instance of MovieVideosBloc
final movieVideosBloc = MovieVideosBloc();
