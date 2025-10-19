import 'package:tmdb/model/person_response.dart';
import 'package:tmdb/repository/repository.dart';
import 'package:rxdart/rxdart.dart';

class PersonsListBloc {
  final MovieRepository _repository;
  final BehaviorSubject<PersonResponse> _subject;

  PersonsListBloc({MovieRepository? repository})
      : _repository = repository ?? MovieRepository(),
        _subject = BehaviorSubject<PersonResponse>();

  Future<void> getPersons() async {
    try {
      final response = await _repository.getPersons();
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

  BehaviorSubject<PersonResponse> get subject => _subject;
}

// Singleton instance of PersonsListBloc
final personsBloc = PersonsListBloc();
