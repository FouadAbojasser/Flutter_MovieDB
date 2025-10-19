import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:tmdb/bloc/get_movies_byGenre_bloc.dart';
import 'package:tmdb/model/movie.dart';
import 'package:tmdb/model/movie_response.dart';
import 'package:tmdb/screens/detail_screen.dart';
import 'package:tmdb/style/theme.dart' as style;

class GenreMovies extends StatefulWidget {
  final int genreId;

  const GenreMovies({super.key, required this.genreId});

  @override
  GenreMoviesState createState() => GenreMoviesState();
}

class GenreMoviesState extends State<GenreMovies> {
  late final int genreId;

  @override
  void initState() {
    super.initState();
    genreId = widget.genreId;
    moviesByGenreBloc.getMoviesByGenre(genreId);
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<MovieResponse>(
      stream: moviesByGenreBloc.subject.stream,
      builder: (context, AsyncSnapshot<MovieResponse> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _buildLoadingWidget();
        }

        if (snapshot.hasError) {
          return _buildErrorWidget(snapshot.error.toString(), () {
            moviesByGenreBloc.getMoviesByGenre(genreId); // Retry fetching movies
          });
        }

        if (snapshot.hasData) {
          if (snapshot.data?.error != null && snapshot.data!.error.isNotEmpty) {
            return _buildErrorWidget(snapshot.data!.error, () {
              moviesByGenreBloc.getMoviesByGenre(genreId); // Retry fetching movies
            });
          }
          return _buildMoviesList(snapshot.data!);
        }

        return const Center(child: Text("Unknown Error Occurred"));
      },
    );
  }

  Widget _buildLoadingWidget() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 25.0,
            width: 25.0,
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              strokeWidth: 4.0,
            ),
          ),
          SizedBox(height: 10),
          Text("Loading movies...", style: TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildErrorWidget(String error, VoidCallback retry) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Error occurred: $error", style: const TextStyle(color: Colors.red)),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: retry,
            child: const Text("Retry"),
          ),
        ],
      ),
    );
  }

  Widget _buildMoviesList(MovieResponse data) {
    List<Movie> movies = data.movies;

    if (movies.isEmpty) {
      return _buildNoMoviesWidget();
    }

    return Container(
      height: 270.0,
      padding: const EdgeInsets.only(left: 10.0),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: movies.length,
        itemBuilder: (context, index) {
          return _buildMovieCard(movies[index]);
        },
      ),
    );
  }

  Widget _buildNoMoviesWidget() {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: const Center(
        child: Text(
          "No More Movies",
          style: TextStyle(color: Colors.black45),
        ),
      ),
    );
  }

  Widget _buildMovieCard(Movie movie) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0, bottom: 10.0, right: 15.0),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MovieDetailScreen(movie: movie),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _buildMoviePoster(movie),
            const SizedBox(height: 10.0),
            _buildMovieTitle(movie.title),
            const SizedBox(height: 5.0),
            _buildMovieRating(movie),
          ],
        ),
      ),
    );
  }

  Widget _buildMoviePoster(Movie movie) {
    return movie.poster!.isEmpty
        ? Container(
      width: 120.0,
      height: 180.0,
      decoration: const BoxDecoration(
        color: style.Colors.secondColor,
        borderRadius: BorderRadius.all(Radius.circular(2.0)),
        shape: BoxShape.rectangle,
      ),
      child: const Center(
        child: Icon(
          EvaIcons.filmOutline,
          color: Colors.white,
          size: 60.0,
        ),
      ),
    )
        : Container(
      width: 150.0,
      height: 170.0,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(2.0)),
        shape: BoxShape.rectangle,
        image: DecorationImage(
          fit: BoxFit.cover,
          image: NetworkImage("https://image.tmdb.org/t/p/w200/${movie.poster}"),
        ),
      ),
    );
  }

  Widget _buildMovieTitle(String title) {
    return SizedBox(
      width: 100,
      child: Text(
        title,
        maxLines: 2,
        style: const TextStyle(
          height: 1.4,
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 11.0,
        ),
      ),
    );
  }

  Widget _buildMovieRating(Movie movie) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Text(
          movie.rating.toString(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 5.0),
        RatingBar(
          itemSize: 8.0,
          ratingWidget: RatingWidget(
            empty: const Icon(
              EvaIcons.star,
              color: style.Colors.secondColor,
            ),
            full: const Icon(
              EvaIcons.star,
              color: style.Colors.secondColor,
            ),
            half: const Icon(
              EvaIcons.star,
              color: style.Colors.secondColor,
            ),
          ),
          initialRating: movie.rating / 2,
          minRating: 1,
          direction: Axis.horizontal,
          allowHalfRating: true,
          itemCount: 5,
          itemPadding: const EdgeInsets.symmetric(horizontal: 2.0),
          onRatingUpdate: (rating) {
            // Optional: Handle rating updates
          },
        ),
      ],
    );
  }
}
