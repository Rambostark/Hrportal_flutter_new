class Attendance {
  int? id;
  String? projectId;
  // String? locationId;
  String? date;
  String? breakTime;
  String? lunchTime;
  String? breakTime3;
  String? breakTime4;
  String? breakTime5;
  String? breakTime6;
  String? checkinTime;
  String? checkoutTime;
  String? checkin_address;
  String? total_hours;
  String? status;
  String? current_status;
  dynamic? photo;
  String? reason;
  // String? createdBy;
  // String? updatedBy;
  // String? createdAt;
  // String? updatedAt;
  dynamic? multipleLocation;
  String? point_1;
  String? point_2;
  String? distance;
  String? address;
  String? difference;
  String? response;
  String? extra_checkin;
  String? extra_checkout;
  String? extra_current_status;
  String? extra_checkin_address;
  String? extra_checkout_address;
  String? extra_total_hours;
  String? extra_photo;
  String? random_id;
  List<MultipleCheckin>? multipleCheckin;

  Attendance(
      {this.id,
      this.projectId,
      // this.locationId,
      this.date,
      this.breakTime,
      this.lunchTime,
      this.breakTime3,
      this.breakTime4,
      this.breakTime5,
      this.breakTime6,
      this.checkinTime,
      this.checkoutTime,
      this.total_hours,
      this.status,
      this.current_status,
      this.photo,
      this.reason,
      // this.createdBy,
      // this.updatedBy,
      // this.createdAt,
      // this.updatedAt,
      this.multipleLocation,
      this.point_1,
      this.point_2,
      this.distance,
      this.address,
      this.checkin_address,
      this.difference,
      this.extra_checkin,
      this.extra_checkout,
      this.extra_current_status,
      this.extra_checkin_address,
      this.extra_checkout_address,
      this.extra_photo,
      this.extra_total_hours,
      this.random_id,
      this.response,
      this.multipleCheckin});

  factory Attendance.fromJson(Map<String, dynamic> json) => Attendance(
        id: json["id"],
        projectId: json["project_id"],
        // locationId: json["location_id"],
        date: (json["date"]),
        breakTime: json["break_time"],
        lunchTime: json["lunch_time"],
        breakTime3: json["break_time3"],
        breakTime4: json["break_time4"],
        breakTime5: json["break_time5"],
        breakTime6: json["break_time6"],
        checkinTime: json["checkin_time"],
        checkoutTime: json["checkout_time"],
        total_hours: json["total_hours"],
        status: json["status"],
        current_status: json["current_status"],
        photo: json["photo"],
        reason: json["reason"],
        // createdBy: json["created_by"],
        // updatedBy: json["updated_by"],
        // createdAt: json["created_at"],
        // updatedAt: json["updated_at"],
        multipleLocation: json["multiple_location"],
        point_1: json["point_1"],
        point_2: json["point_2"],
        distance: json["distance"],
        address: json["address"],
        checkin_address: json["checkin_address"],
        difference: json["difference"],
        response: json["response_status"],
        //multipleCheckin: List<MultipleCheckin>.from(
        // json["multiple_checkin"].map((x) => MultipleCheckin.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        //"id": id,
        //"user_id": userId,
        "project_id": projectId,
        //"location_id": locationId,
        "date": date,
        "break_time": breakTime,
        "lunch_time": lunchTime,
        "break_time3": breakTime3,
        "break_time4": breakTime4,
        "break_time5": breakTime5,
        "break_time6": breakTime6,
        "checkin_time": checkinTime,
        "checkout_time": checkoutTime,
        "total_hours": total_hours,
        // "status": status,
        "current_status": current_status,
        "photo": photo,
        "reason": reason,
        // "created_by": createdBy,
        // "updated_by": updatedBy,
        // "created_at": createdAt,
        // "updated_at": updatedAt,
        "point_1": point_1,
        "point_2": point_2,
        "distance": distance,
        "address": address,
        "difference": difference,
        // "multiple_location": multipleLocation,
      };
  Map<String, dynamic> toJsonForExtra() => {
        "date": date,
        "extra_current_status": extra_current_status,
        "point_1": point_1,
        "point_2": point_2,
        "distance": distance,
        "address": address,
        "difference": difference,
        "extra_checkin": extra_checkin,
        "extra_checkout": extra_checkout,
        "extra_photo": extra_photo,
        "project_id": projectId,
        "random_id": random_id,
        "extra_checkin_address": extra_checkin_address,
        "extra_checkout_address": extra_checkout_address,
        "extra_total_hours": extra_total_hours
      };
  factory Attendance.fromJsonForExtra(Map<String, dynamic> json) => Attendance(
        // id: json["id"],
        // projectId: json["project_id"],
        // // locationId: json["location_id"],
        // date: (json["date"]),
        // breakTime: json["break_time"],
        // lunchTime: json["lunch_time"],
        // breakTime3: json["break_time3"],
        // breakTime4: json["break_time4"],
        // breakTime5: json["break_time5"],
        // breakTime6: json["break_time6"],
        // checkinTime: json["checkin_time"],
        // checkoutTime: json["checkout_time"],
        // totalHours: json["total_hours"],
        // status: json["status"],
        // current_status: json["current_status"],
        // photo: json["photo"],
        // reason: json["reason"],
        // // createdBy: json["created_by"],
        // // updatedBy: json["updated_by"],
        // // createdAt: json["created_at"],
        // // updatedAt: json["updated_at"],
        // multipleLocation: json["multiple_location"],
        // point_1: json["point_1"],
        // point_2: json["point_2"],
        // distance: json["distance"],
        // address: json["address"],
        // checkin_address: json["checkin_address"],
        // difference: json["difference"],
        // response: json["response_status"],
        multipleCheckin: List<MultipleCheckin>.from(
            json["multiple_checkin"].map((x) => MultipleCheckin.fromJson(x))),
      );
}

class MultipleCheckin {
  String checkinTime;
  String checkoutTime;
  String randomId;
  String currentStatus;
  String checkinAddress;

  MultipleCheckin({
    required this.checkinTime,
    required this.checkoutTime,
    required this.randomId,
    required this.currentStatus,
    required this.checkinAddress,
  });

  factory MultipleCheckin.fromJson(Map<String, dynamic> json) =>
      MultipleCheckin(
        checkinTime: json["checkin_time"],
        checkoutTime: json["checkout_time"],
        randomId: json["random_id"],
        currentStatus: json["current_status"],
        checkinAddress: json['checkin_address'],
      );
}
