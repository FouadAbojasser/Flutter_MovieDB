class Cast {
  final int id;
  final String character;
  final String name;
  final String? img;

  const Cast({
    required this.id,
    required this.character,
    required this.name,
    this.img,
  });

  factory Cast.fromJson(Map<String, dynamic> json) {
    return Cast(
      id: json["cast_id"] ?? 0, // Provide a fallback in case of null
      character: json["character"] ?? 'Unknown',
      name: json["name"] ?? 'Unknown',
      img: json["profile_path"], // `img` is nullable, no fallback needed
    );
  }
}
