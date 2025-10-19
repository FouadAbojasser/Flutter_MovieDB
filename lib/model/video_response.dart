import 'package:tmdb/model/video.dart';

class VideoResponse {
  final List<Video> videos;
  final String error;

  // Constructor with named parameters
  const VideoResponse({
    required this.videos,
    required this.error,
  });

  // Factory constructor to create a VideoResponse instance from JSON
  factory VideoResponse.fromJson(Map<String, dynamic> json) {
    return VideoResponse(
      videos: (json["results"] as List<dynamic>?)
          ?.map((i) => Video.fromJson(i as Map<String, dynamic>))
          .toList() ??
          [], // Default to an empty list if "results" is null
      error: "",
    );
  }

  // Factory constructor for handling errors
  factory VideoResponse.withError(String errorValue) {
    return VideoResponse(
      videos: [], // Empty list on error
      error: errorValue,
    );
  }
}
