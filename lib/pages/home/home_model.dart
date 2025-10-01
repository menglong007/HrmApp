class StaffModel {
  final String position;
  final String contract;
  final String? phone;
  final String? address;

  StaffModel({
    required this.position,
    required this.contract,
    required this.phone,
    required this.address,
  });

  factory StaffModel.fromJson(Map<String, dynamic> json) {
    return StaffModel(position: json['position'], contract: json['contract'], phone: json['phone'], address: json['address']);
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic> {};
    data['position'] = position;
    data['contract'] = contract;
    data['phone'] = phone;
    data['address'] = address;
    return data;
  }
}

class MyProfileModel {
  final String username;
  final String? contract;
  String? profile;
  final StaffModel? staff;

  MyProfileModel({
    required this.username,
    this.contract,
    required this.profile,
    this.staff
  });

  factory MyProfileModel.fromJson(Map<String, dynamic> json) {
    return MyProfileModel(
      username: json['username'],
      contract: json['contract'],
      profile: json['profile'].toString().contains('https') ? json['profile'] : "https://storage.googleapis.com/hrm_system-bucket-public/${json['profile']}",
      staff: json['staff'] == null ? null : StaffModel.fromJson(json['staff'])
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic> {};
    data['username'] = username;
    data['contract'] = contract;
    data['profile'] = profile;
    return data;
  }
}
