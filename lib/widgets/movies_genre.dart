import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:tmdb/model/movie.dart';
import 'package:tmdb/screens/detail_screen.dart'; // Assuming this is where your detail screen is located
import 'package:tmdb/style/theme.dart' as style;

class MovieGenre extends StatefulWidget {
  final List<Movie> movies;

  const MovieGenre({super.key, required this.movies});

  @override
  MovieGenreState createState() => MovieGenreState();
}

class MovieGenreState extends State<MovieGenre> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 270.0,
      padding: const EdgeInsets.only(left: 10.0),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: widget.movies.length,
        itemBuilder: (context, index) {
          return _buildMovieCard(widget.movies[index]);
        },
      ),
    );
  }

  Widget _buildMovieCard(Movie movie) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0, bottom: 10.0, right: 15.0),
      child: GestureDetector(
        onTap: () {
          // Navigate to movie detail screen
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
    return Hero(
      tag: movie.id,
      child: movie.poster == null || movie.poster!.isEmpty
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
        width: 120.0,
        height: 180.0,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(2.0)),
          shape: BoxShape.rectangle,
          image: DecorationImage(
            fit: BoxFit.cover,
            image: NetworkImage("https://image.tmdb.org/t/p/w200/${movie.poster!}"),
            // Add an error handling placeholder image
          ),
        ),
        child: const Center(
          child: CircularProgressIndicator(), // Optional: Show a loading spinner while the image loads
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
            // Optional: Handle rating updates if necessary
          },
        ),
      ],
    );
  }
}
