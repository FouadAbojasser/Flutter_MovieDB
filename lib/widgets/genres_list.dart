import 'package:flutter/material.dart';
import 'package:tmdb/bloc/get_movies_byGenre_bloc.dart';
import 'package:tmdb/model/genre.dart';
import 'package:tmdb/style/theme.dart' as style;
import 'package:tmdb/widgets/movies_by_genre.dart';



class GenresList extends StatefulWidget {
  final List<Genre> genres;

  const GenresList({super.key, required this.genres});

  @override
  GenresListState createState() => GenresListState();
}

class GenresListState extends State<GenresList> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(vsync: this, length: widget.genres.length);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        moviesByGenreBloc.drainStream();
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.genres.isEmpty) {
      return const Center(
        child: Text(
          "No Genres Available",
          style: TextStyle(color: Colors.white),
        ),
      );
    }

    return SizedBox(
      height: 360.0,
      child: Scaffold(
        appBar: _buildAppBar(),
        backgroundColor: style.Colors.mainColor,
        body: TabBarView(
          controller: _tabController,
          physics: const NeverScrollableScrollPhysics(),
          children: widget.genres.map((Genre genre) {
            return GenreMovies(genreId: genre.id!);
          }).toList(),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: style.Colors.mainColor,
      bottom: TabBar(
        controller: _tabController,
        indicatorColor: style.Colors.secondColor,
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorWeight: 3.0,
        unselectedLabelColor: style.Colors.titleColor,
        labelColor: Colors.white,
        isScrollable: true,
        tabs: widget.genres.map((Genre genre) {
          return Container(
            padding: const EdgeInsets.only(bottom: 15.0, top: 0.0),
            child: Text(
              genre.name!.toUpperCase(),
              style: const TextStyle(
                fontSize: 14.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
