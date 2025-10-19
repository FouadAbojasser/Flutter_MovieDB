class Video {
  final String id;
  final String key;
  final String name;
  final String site;
  final String type;

  // Constructor with named parameters for better readability
  const Video({
    required this.id,
    required this.key,
    required this.name,
    required this.site,
    required this.type,
  });

  // Factory constructor to create a Video instance from JSON
  factory Video.fromJson(Map<String, dynamic> json) {
    return Video(
      id: json["id"] as String,
      key: json["key"] as String,
      name: json["name"] as String,
      site: json["site"] as String,
      type: json["type"] as String,
    );
  }
}
