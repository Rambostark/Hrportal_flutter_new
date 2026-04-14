class LoginResponse {
  String status;
  String token;
  String role;

  LoginResponse({
    required this.status,
    required this.token,
    required this.role,
  });
  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        status: json["status"],
        token: json["token"],
        role: json["role"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "token": token,
        "role": role,
      };
}

class LoginRequest {
  String phone;
  String password;
  String deviceId;

  LoginRequest({
    required this.phone,
    required this.password,
    required this.deviceId,
  });

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      "phone": phone,
      "password": password,
      "device_id": deviceId,
    };
    return map;
  }
}

class EmailRequest {
  String email;
  EmailRequest({required this.email});
  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      "email": email,
    };
    return map;
  }
}
