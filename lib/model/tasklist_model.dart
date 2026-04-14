class Profile {
  int id;
  int projectId;
  String projectName;
  String projectAddress;
  String point1;
  String point2;
  String distance;
  String name;
  String? photo;

  Profile({
    required this.id,
    required this.projectId,
    required this.projectName,
    required this.projectAddress,
    required this.point1,
    required this.point2,
    required this.distance,
    required this.name,
    this.photo,
  });

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
        id: json["id"],
        projectId: json["project_id"],
        projectName: json["project_name"],
        projectAddress: json["project_address"],
        point1: json["point_1"],
        point2: json["point_2"],
        distance: json["distance"],
        name: json["name"],
        photo: json["photo"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "project_id": projectId,
        "project_name": projectName,
        "project_address": projectAddress,
        "point_1": point1,
        "point_2": point2,
        "distance": distance,
        "name": name,
        "photo": photo,
      };
}
