import 'package:flutter/material.dart';
import 'package:tmdb/bloc/get_movie_detail_bloc.dart';
import 'package:tmdb/model/movie_detail.dart';
import 'package:tmdb/model/movie_detail_response.dart';
import 'package:tmdb/style/theme.dart' as style;

import '../model/genre.dart';

class MovieInfo extends StatefulWidget {
  final int id;

  const MovieInfo({super.key, required this.id});

  @override
  MovieInfoState createState() => MovieInfoState();
}

class MovieInfoState extends State<MovieInfo> {
  late final int id;

  @override
  void initState() {
    super.initState();
    id = widget.id;
    movieDetailBloc.getMovieDetail(id);
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<MovieDetailResponse>(
      stream: movieDetailBloc.subject.stream,
      builder: (context, AsyncSnapshot<MovieDetailResponse> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _buildLoadingWidget();
        }

        if (snapshot.hasData) {
          if (snapshot.data?.error != null && snapshot.data!.error.isNotEmpty) {
            return _buildErrorWidget(snapshot.data!.error, () {
              movieDetailBloc.getMovieDetail(id); // Retry fetching the movie details
            });
          }
          return _buildMovieDetailWidget(snapshot.data!);
        }

        if (snapshot.hasError) {
          return _buildErrorWidget(snapshot.error.toString(), () {
            movieDetailBloc.getMovieDetail(id); // Retry fetching the movie details
          });
        }

        return const Center(child: Text("Unknown Error Occurred"));
      },
    );
  }

  Widget _buildLoadingWidget() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildErrorWidget(String error, VoidCallback retry) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Error occurred: $error"),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: retry,
            child: const Text("Retry"),
          ),
        ],
      ),
    );
  }

  Widget _buildMovieDetailWidget(MovieDetailResponse data) {
    MovieDetail detail = data.movieDetail!;

    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _buildInfoRow("BUDGET", "${detail.budget}\$", "DURATION", "${detail.runtime} min", "RELEASE DATE", detail.releaseDate),
          const SizedBox(height: 10.0),
          _buildGenres(detail.genres),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label1, String value1, String label2, String value2, String label3, String value3) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        _buildInfoColumn(label1, value1),
        _buildInfoColumn(label2, value2),
        _buildInfoColumn(label3, value3),
      ],
    );
  }

  Widget _buildInfoColumn(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: const TextStyle(
            color: style.Colors.titleColor,
            fontWeight: FontWeight.w500,
            fontSize: 12.0,
          ),
        ),
        const SizedBox(height: 10.0),
        Text(
          value,
          style: const TextStyle(
            color: style.Colors.secondColor,
            fontWeight: FontWeight.bold,
            fontSize: 12.0,
          ),
        ),
      ],
    );
  }

  Widget _buildGenres(List<Genre> genres) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text(
          "GENRES",
          style: TextStyle(
            color: style.Colors.titleColor,
            fontWeight: FontWeight.w500,
            fontSize: 12.0,
          ),
        ),
        const SizedBox(height: 10.0),
        Container(
          height: 38.0,
          padding: const EdgeInsets.only(right: 10.0, top: 10.0),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: genres.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 10.0),
                child: Container(
                  padding: const EdgeInsets.all(5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5.0),
                    border: Border.all(width: 1.0, color: Colors.white),
                  ),
                  child: Text(
                    genres[index].name!,
                    maxLines: 2,
                    style: const TextStyle(
                      height: 1.4,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 9.0,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
