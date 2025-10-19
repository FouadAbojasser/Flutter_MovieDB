import 'package:tmdb/model/cast.dart';

class CastResponse {
  final List<Cast> casts;
  final String? error;

  const CastResponse({
    required this.casts,
    this.error,
  });

  factory CastResponse.fromJson(Map<String, dynamic> json) {
    return CastResponse(
      casts: (json["cast"] as List<dynamic>?)
          ?.map((i) => Cast.fromJson(i as Map<String, dynamic>))
          .toList() ??
          [], // Handle null gracefully with an empty list fallback
      error: null, // No error on successful parsing
    );
  }

  factory CastResponse.withError(String errorValue) {
    return CastResponse(
      casts: [],
      error: errorValue,
    );
  }
}
