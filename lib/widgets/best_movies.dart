import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:tmdb/bloc/get_movies_bloc.dart';
import 'package:tmdb/model/movie.dart';
import 'package:tmdb/model/movie_response.dart';
import 'package:tmdb/style/theme.dart' as style;

class BestMovies extends StatefulWidget {
  const BestMovies({super.key});

  @override
  BestMoviesState createState() => BestMoviesState();
}

class BestMoviesState extends State<BestMovies> {
  @override
  void initState() {
    super.initState();
    moviesBloc.getMovies();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Padding(
          padding: EdgeInsets.only(left: 10.0, top: 20.0),
          child: Text(
            "BEST POPULAR MOVIES",
            style: TextStyle(
              color: style.Colors.titleColor,
              fontWeight: FontWeight.w500,
              fontSize: 12.0,
            ),
          ),
        ),
        const SizedBox(height: 5.0),
        StreamBuilder<MovieResponse>(
          stream: moviesBloc.subject.stream,
          builder: (context, AsyncSnapshot<MovieResponse> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return _buildLoadingWidget();
            } else if (snapshot.hasError) {
              return _buildErrorWidget(snapshot.error.toString());
            } else if (snapshot.hasData) {
              final data = snapshot.data!;
              if (data.error.isNotEmpty) {
                return _buildErrorWidget(data.error.toString());
              }
              return _buildMoviesList(data.movies);
            } else {
              return const SizedBox.shrink(); // Just in case
            }
          },
        ),
      ],
    );
  }

  Widget _buildLoadingWidget() {
    return const Center(
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
      ),
    );
  }

  Widget _buildErrorWidget(String error) {
    return Center(
      child: Text(
        "Error occurred: $error",
        style: const TextStyle(color: Colors.white),
      ),
    );
  }

  Widget _buildMoviesList(List<Movie>? movies) {
    if (movies == null || movies.isEmpty) {
      return _buildEmptyStateWidget();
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

  Widget _buildEmptyStateWidget() {
    return const Center(
      child: Text(
        "No More Movies",
        style: TextStyle(color: Colors.black45),
      ),
    );
  }

  Widget _buildMovieCard(Movie movie) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0, bottom: 10.0, right: 15.0),
      child: GestureDetector(
        onTap: () {
          // Implement navigation to movie detail screen here
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Hero(
              tag: movie.id,
              child: Container(
                width: 120.0,
                height: 180.0,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(2.0)),
                  shape: BoxShape.rectangle,
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: NetworkImage(
                      "https://image.tmdb.org/t/p/w200/${movie.poster}",
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10.0),
            SizedBox(
              width: 100,
              child: Text(
                movie.title,
                maxLines: 2,
                style: const TextStyle(
                  height: 1.4,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 11.0,
                ),
              ),
            ),
            const SizedBox(height: 5.0),
            _buildRatingRow(movie),
          ],
        ),
      ),
    );
  }

  Widget _buildRatingRow(Movie movie) {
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
        RatingBar.builder(
          initialRating: movie.rating,
          minRating: 1,
          direction: Axis.horizontal,
          allowHalfRating: true,
          itemCount: 5,
          itemSize: 8.0,
          unratedColor: Colors.grey,
          itemPadding: const EdgeInsets.symmetric(horizontal: 2.0),
          itemBuilder: (context, _) => const Icon(
            EvaIcons.star,
            color: style.Colors.secondColor,
          ),
          onRatingUpdate: (rating) {
            // Handle rating update if needed
          },
        ),
      ],
    );
  }
}
