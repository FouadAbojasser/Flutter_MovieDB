class Person {
  final int id;
  final double popularity;
  final String name;
  final String? profileImg;
  final String known;

  const Person({
    required this.id,
    required this.popularity,
    required this.name,
    this.profileImg,
    required this.known,
  });

  factory Person.fromJson(Map<String, dynamic> json) {
    return Person(
      id: json["id"] as int,
      popularity: (json["popularity"] as num).toDouble(),
      name: json["name"] as String,
      profileImg: json["profile_path"] as String?,
      known: json["known_for_department"] as String,
    );
  }
}
