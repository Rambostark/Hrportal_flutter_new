class AttendanceList {
  String date;
  String projectName;
  String projectAddress;
  String status;
  LocationDetails locationDetails;

  AttendanceList(
      {required this.date,
      required this.projectName,
      required this.projectAddress,
      required this.status,
      required this.locationDetails});
  factory AttendanceList.fromJson(Map<String, dynamic> json) => AttendanceList(
      date: json['date'],
      projectName: json['project_name'],
      projectAddress: json['project_address'],
      status: json['status'],
      locationDetails: LocationDetails.fromJson(json['locationDetails']));
}

class LocationDetails {
  int id;
  String address;

  LocationDetails({
    required this.id,
    required this.address,
  });

  factory LocationDetails.fromJson(Map<String, dynamic> json) =>
      LocationDetails(
        id: json["id"],
        address: json["address"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "address": address,
      };
}
