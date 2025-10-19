import 'package:flutter/material.dart';
import 'package:tmdb/bloc/get_genres_bloc.dart';
import 'package:tmdb/model/genre.dart';
import 'package:tmdb/model/genre_response.dart';
import 'genres_list.dart';

class GenresScreen extends StatefulWidget {
  const GenresScreen({super.key});

  @override
  GenresScreenState createState() => GenresScreenState();
}

class GenresScreenState extends State<GenresScreen> {
  @override
  void initState() {
    super.initState();
    genresBloc.getGenres();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<GenreResponse>(
      stream: genresBloc.subject.stream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const _LoadingWidget();
        } else if (snapshot.hasError) {
          return _ErrorWidget(error: snapshot.error.toString());
        } else if (snapshot.hasData) {
          return _buildHomeWidget(snapshot.data!);
        } else {
          return const _ErrorWidget(error: "Unknown error occurred.");
        }
      },
    );
  }

  Widget _buildHomeWidget(GenreResponse data) {
    List<Genre> genres = data.genres;

    if (genres.isEmpty) {
      return const _EmptyGenresWidget();
    } else {
      return GenresList(genres: genres);
    }
  }
}

// Loading Widget
class _LoadingWidget extends StatelessWidget {
  const _LoadingWidget();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
      ),
    );
  }
}

// Error Widget
class _ErrorWidget extends StatelessWidget {
  final String error;

  const _ErrorWidget({required this.error});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Error occurred: $error",
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}

// Empty Genres Widget
class _EmptyGenresWidget extends StatelessWidget {
  const _EmptyGenresWidget();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width,
      child: const Center(
        child: Text(
          "No Genres Available",
          style: TextStyle(color: Colors.black45),
        ),
      ),
    );
  }
}
