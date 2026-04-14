class LeaveModel {
  int id;
  int userId;
  String startDate;
  String endDate;
  String noOfDays;
  String reason;
  dynamic approvedBy;
  String status;
  String createdAt;
  String updatedAt;
  String requestType;

  LeaveModel({
    required this.id,
    required this.userId,
    required this.startDate,
    required this.endDate,
    required this.noOfDays,
    required this.reason,
    required this.approvedBy,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.requestType,
  });

  factory LeaveModel.fromJson(Map<String, dynamic> json) => LeaveModel(
        id: json["id"],
        userId: json["user_id"],
        startDate: (json["startDate"]),
        endDate: (json["endDate"]),
        noOfDays: json["no_of_days"],
        reason: json["reason"],
        approvedBy: json["approved_by"],
        status: json["status"],
        createdAt: (json["created_at"]),
        updatedAt: (json["updated_at"]),
        requestType: json["request_type"],
      );
}

class LeaveRequest {
  String userId;
  String startDate;
  String endDate;
  String noOfDays;
  String reason;
  String requestType;

  LeaveRequest(
      {required this.userId,
      required this.startDate,
      required this.endDate,
      required this.noOfDays,
      required this.reason,
      required this.requestType});

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      "user_id": userId,
      "startDate": startDate,
      "endDate": endDate,
      "no_of_days": noOfDays,
      "reason": reason,
      "request_type": requestType,
    };
    return map;
  }
}
