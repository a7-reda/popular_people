class Results {
  int? gender;
  int? id;
  String? knownForDepartment;
  String? name;

  Results({
    this.gender,
    this.id,
    this.knownForDepartment,
    this.name,
  });

  Results.fromJson(Map<String, dynamic> json) {
    gender = json['gender'];
    id = json['id'];
    knownForDepartment = json['known_for_department'];
    name = json['name'];
  }
}
