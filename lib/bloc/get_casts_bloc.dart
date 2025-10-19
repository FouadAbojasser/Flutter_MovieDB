import 'package:flutter/material.dart';
import 'package:tmdb/model/cast_response.dart';
import 'package:tmdb/repository/repository.dart';
import 'package:rxdart/rxdart.dart';

class CastsBloc {
  final MovieRepository _repository;
  final BehaviorSubject<CastResponse> _subject;

  CastsBloc({MovieRepository? repository})
      : _repository = repository ?? MovieRepository(),
        _subject = BehaviorSubject<CastResponse>();

  Future<void> getCasts(int id) async {
    try {
      final response = await _repository.getCasts(id);
      _subject.sink.add(response);
    } catch (e) {
      _subject.sink.addError(e);
    }
  }

  Future<void> drainStream() async {
    await _subject.drain();
  }

  @mustCallSuper
  Future<void> dispose() async {
    await drainStream();
    await _subject.close();
  }

  BehaviorSubject<CastResponse> get subject => _subject;
}

// Singleton instance of CastsBloc
final castsBloc = CastsBloc();
