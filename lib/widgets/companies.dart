import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:tmdb/bloc/get_casts_bloc.dart';
import 'package:tmdb/model/cast.dart';
import 'package:tmdb/model/cast_response.dart';
import 'package:tmdb/style/theme.dart' as style;

class Companies extends StatefulWidget {
  final int id;

  const Companies({super.key, required this.id});

  @override
  CompaniesState createState() => CompaniesState();
}

class CompaniesState extends State<Companies> {
  @override
  void initState() {
    super.initState();
    castsBloc.getCasts(widget.id);
  }

  @override
  void dispose() {
    castsBloc.drainStream();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Padding(
          padding: EdgeInsets.only(left: 10.0, top: 20.0),
          child: Text(
            "CASTS",
            style: TextStyle(
              color: style.Colors.titleColor,
              fontWeight: FontWeight.w500,
              fontSize: 12.0,
            ),
          ),
        ),
        const SizedBox(height: 5.0),
        StreamBuilder<CastResponse>(
          stream: castsBloc.subject.stream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const _LoadingWidget();
            } else if (snapshot.hasError) {
              return _ErrorWidget(error: snapshot.error.toString());
            } else if (snapshot.hasData) {
              return _buildCastWidget(snapshot.data!);
            } else {
              return const _ErrorWidget(error: "Unknown error occurred.");
            }
          },
        ),
      ],
    );
  }

  Widget _buildCastWidget(CastResponse data) {
    List<Cast> casts = data.casts;

    if (casts.isEmpty) {
      return const _EmptyCastWidget();
    } else {
      return _CastList(casts: casts);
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

// Empty Cast Widget
class _EmptyCastWidget extends StatelessWidget {
  const _EmptyCastWidget();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: const Center(
        child: Text(
          "No Cast Available",
          style: TextStyle(color: Colors.black45),
        ),
      ),
    );
  }
}

// Cast List Widget
class _CastList extends StatelessWidget {
  final List<Cast> casts;

  const _CastList({required this.casts});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140.0,
      padding: const EdgeInsets.only(left: 10.0),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: casts.length,
        itemBuilder: (context, index) {
          return _CastItem(cast: casts[index]);
        },
      ),
    );
  }
}

// Individual Cast Item Widget
class _CastItem extends StatelessWidget {
  final Cast cast;

  const _CastItem({required this.cast});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 10.0, right: 8.0),
      width: 100.0,
      child: GestureDetector(
        onTap: () {
          // Navigate to cast detail screen
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Hero(
              tag: 'cast_${cast.id}', // Ensure unique tag
              child: cast.img?.isEmpty ?? true
                  ? const _PlaceholderImage()
                  : _CastImage(imgPath: cast.img!),
            ),
            const SizedBox(height: 10.0),
            Text(
              cast.name,
              maxLines: 2,
              style: const TextStyle(
                height: 1.4,
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 9.0,
              ),
            ),
            const SizedBox(height: 3.0),
            Text(
              cast.character,
              maxLines: 2,
              textAlign: TextAlign.center,
              style: const TextStyle(
                height: 1.4,
                color: style.Colors.titleColor,
                fontWeight: FontWeight.bold,
                fontSize: 7.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Placeholder Image Widget
class _PlaceholderImage extends StatelessWidget {
  const _PlaceholderImage();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70.0,
      height: 70.0,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: style.Colors.secondColor,
      ),
      child: const Icon(
        FontAwesomeIcons.userLarge,
        color: Colors.white,
      ),
    );
  }
}

// Cast Image Widget
class _CastImage extends StatelessWidget {
  final String imgPath;

  const _CastImage({required this.imgPath});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70.0,
      height: 70.0,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        image: DecorationImage(
          fit: BoxFit.cover,
          image: NetworkImage("https://image.tmdb.org/t/p/w300/$imgPath"),
        ),
      ),
    );
  }
}
