
class MembersModel {
  final String staffId;
  final String staff;
  final String position;
  final String? photo;

  MembersModel({
    required this.staffId,
    required this.staff,
    required this.position,
    this.photo,
  });

  factory MembersModel.fromJson(Map<String, dynamic> json) {
    return MembersModel(
      staffId: json['staffId'],
      staff: json['staff'],
      position: json['position'],
      photo: json['photo'],
    );
  }
}