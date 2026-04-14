class ProfileModel {
  int id;
  String name;
  String email;
  String address;
  String phone;
  String dateOfBirth;
  String joiningDate;
  String role;
  String image;
  String bankname;
  String branchname;
  String accountnumber;
  String accountname;
  String ifsc;

  ProfileModel({
    required this.id,
    required this.name,
    required this.email,
    required this.address,
    required this.phone,
    required this.dateOfBirth,
    required this.joiningDate,
    required this.role,
    required this.image,
    required this.bankname,
    required this.branchname,
    required this.accountnumber,
    required this.accountname,
    required this.ifsc,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        address: json["address"],
        phone: json["phone"],
        dateOfBirth: json["date_of_birth"],
        joiningDate: json["joining_date"],
        role: json["role"],
        image: json["image"],
        bankname: json["bankname"],
        branchname: json["branchname"],
        accountnumber: json["accountnumber"],
        accountname: json["accountname"],
        ifsc: json["ifsc"],
      );
}
