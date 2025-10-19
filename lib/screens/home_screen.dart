import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:tmdb/style/theme.dart' as style;
import 'package:tmdb/widgets/best_movies.dart';
import 'package:tmdb/widgets/genres.dart';
import 'package:tmdb/widgets/now_playing.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: style.Colors.mainColor,
      appBar: _buildAppBar(context),
      body: const _HomeBody(),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: style.Colors.mainColor,
      centerTitle: true,
      leading: const Icon(
        EvaIcons.menu2Outline,
        color: Colors.white,
      ),
      title: const Text(
        "Now Playing",
        style: TextStyle(color: Colors.white),
      ),
      actions: <Widget>[
        IconButton(
          onPressed: (){},
          icon: const Icon(
            EvaIcons.searchOutline,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

}

// Body of the Home Screen
class _HomeBody extends StatelessWidget {
  const _HomeBody();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children:  const <Widget>[
        NowPlaying(),
        GenresScreen(),
        // PersonsList(),
        BestMovies(),
      ],
    );
  }
}




