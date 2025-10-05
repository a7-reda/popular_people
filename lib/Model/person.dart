class PersonDetails {
  final String? birthday;
  final String? biography;
  final String? knownAs;
  final double? popularity;
  final String? image;

  PersonDetails({
    this.image,
    this.birthday,
    this.biography,
    this.knownAs,
    this.popularity,
  });

  factory PersonDetails.fromJson(Map<String, dynamic> json) {
    return PersonDetails(
      birthday: json["birthday"],
      biography: json["biography"],
      knownAs: (json["also_known_as"] != null &&
              (json["also_known_as"] as List).isNotEmpty)
          ? json["also_known_as"][0]
          : "Not found",
      popularity: (json["popularity"] is int)
          ? (json["popularity"] as int).toDouble()
          : json["popularity"],
      image: json["profile_path"],
    );
  }
}
