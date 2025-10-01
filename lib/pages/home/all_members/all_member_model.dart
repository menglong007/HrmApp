
class AllMemberModel {
  final String staff;
  final String position;
  final String? photo;

  AllMemberModel({
    required this.staff,
    required this.position,
    this.photo,
  });

  factory AllMemberModel.fromJson(Map<String, dynamic> json) {
    return AllMemberModel(
      staff: json['staff'],
      position: json['position'],
      photo: json['photo'],
    );
  }
}