import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tmdb/bloc/get_movie_videos_bloc.dart';
import 'package:tmdb/model/movie.dart';
import 'package:tmdb/model/video_response.dart';
import 'package:tmdb/style/theme.dart' as style;
import 'package:tmdb/widgets/casts.dart';
import 'package:tmdb/widgets/movie_info.dart';
import 'package:tmdb/widgets/similar_movies.dart';
import 'package:url_launcher/url_launcher.dart';

class MovieDetailScreen extends StatefulWidget {
  final Movie movie;

  const MovieDetailScreen({super.key, required this.movie});

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  String? youtubeVideoKey;

  @override
  void initState() {
    super.initState();
    movieVideosBloc.getMovieVideos(widget.movie.id);
  }

  @override
  void dispose() {
    movieVideosBloc.drainStream();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: style.Colors.mainColor,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverPadding(
            padding: EdgeInsets.zero,
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildRatingRow(),
                _buildSectionTitle("OVERVIEW"),
                _buildOverview(),
                MovieInfo(id: widget.movie.id),
                Casts(id: widget.movie.id),
                SimilarMovies(id: widget.movie.id),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      backgroundColor: style.Colors.mainColor,
      expandedHeight: 200.0,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          widget.movie.title,
          overflow: TextOverflow.clip,
          style: const TextStyle(
            fontSize: 12.0,
            fontWeight: FontWeight.normal,
            color: Colors.white30,
          ),
        ),
        background: Stack(
          children: [
            _buildBackgroundImage(),
            _buildGradientOverlay(),
            Center(child: _buildPlayButton()),
          ],
        ),
      ),
    );
  }

  Widget _buildBackgroundImage() {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.cover,
          image: NetworkImage(
            "https://image.tmdb.org/t/p/original/${widget.movie.backPoster}",
          ),
        ),
      ),
      child: Container(color: Colors.black.withOpacity(0.5)),
    );
  }

  Widget _buildGradientOverlay() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          stops: const [0.1, 0.9],
          colors: [
            Colors.black.withOpacity(0.9),
            Colors.black.withOpacity(0.0),
          ],
        ),
      ),
    );
  }

  Widget _buildPlayButton() {
    return StreamBuilder<VideoResponse>(
      stream: movieVideosBloc.subject.stream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _buildLoadingWidget();
        } else if (snapshot.hasError) {
          return _buildErrorWidget(snapshot.error.toString());
        } else if (snapshot.hasData && snapshot.data!.videos.isNotEmpty) {
          youtubeVideoKey = snapshot.data!.videos[0].key;
          return _buildIconButton();
        } else {
          return _buildErrorWidget("No trailers available.");
        }
      },
    );
  }

  Widget _buildIconButton() {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white70, width: 2),
      ),
      child: IconButton(
        iconSize: 40,
        hoverColor: Colors.red,
        tooltip: 'Play Trailer',
        icon: const Icon(Icons.play_arrow, color: Colors.white70),
        onPressed: () => _launchYouTube(),
      ),
    );
  }

  Future<void> _launchYouTube() async {
    if (youtubeVideoKey != null) {
      final youtubeUrl = 'https://www.youtube.com/watch?v=$youtubeVideoKey';
      final youtubeUri = Uri.parse(youtubeUrl);

      if (await canLaunchUrl(youtubeUri)) {
        await launchUrl(youtubeUri);
      } else {
        _showSnackBar("Could not launch YouTube.");
      }
    } else {
      _showSnackBar("No video available to share.");
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Widget _buildRatingRow() {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0, top: 20.0),
      child: Row(
        children: [
          Text(
            widget.movie.rating.toString(),
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 5.0),
          RatingBarIndicator(
            rating: (widget.movie.rating) / 2,
            itemBuilder: (context, _) => const Icon(
              EvaIcons.star,
              color: style.Colors.secondColor,
            ),
            itemSize: 10.0,
            direction: Axis.horizontal,
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white70, size: 15),
            onPressed: _shareMovie,
            tooltip: 'Share Movie',
          ),
        ],
      ),
    );
  }

  Future<void> _shareMovie() async {
    await Share.share(
      'Movie: ${widget.movie.title}\nWatch the trailer:\nhttps://www.youtube.com/watch?v=$youtubeVideoKey',
      subject: 'Check out this movie!',
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0, top: 20.0),
      child: Text(
        title,
        style: const TextStyle(
          color: style.Colors.titleColor,
          fontWeight: FontWeight.w500,
          fontSize: 12.0,
        ),
      ),
    );
  }

  Widget _buildOverview() {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Text(
        widget.movie.overview ,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12.0,
          height: 1.5,
        ),
      ),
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
}
