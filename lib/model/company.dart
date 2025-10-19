class Company {
  final int? id;
  final String? logo;
  final String? name;
  final String? country;

  const Company({
    required this.id,
    required this.logo,
    required this.name,
    required this.country,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      id: json["id"] as int?,
      logo: json["logo_path"] as String?,
      name: json["name"] as String?,
      country: json["origin_country"] as String?,
    );
  }
}
