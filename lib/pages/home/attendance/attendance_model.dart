class TableItemModel {
  final String location;
  final String at;
  final String type;
  final String? note;

  TableItemModel({
    required this.location,
    required this.at,
    required this.type,
    this.note,
  });

  factory TableItemModel.formJson(Map<String, dynamic> json) {
    return TableItemModel(location: json['location'], at: json['at'], type: json['type'], note: json['note']);
  }
}

class LocationModel{
  final String id;
  final String name;

  LocationModel({
    required this.id,
    required this.name,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      id: json['id'],
      name: json['name']
    );
  }
}

class CheckModel {
  final String locationId;
  final String? note;
  final String? staffId;
  final num latitude;
  final num longitude;

  CheckModel({
    required this.locationId,
    required this.note,
    this.staffId,
    this.latitude = 0,
    this.longitude = 0,
  });

  Map<String, dynamic> toJson() {
    final data = <String, dynamic> {};
    data['locationId'] = locationId;
    data['note'] = note;
    if(staffId != null) {
      data['staffId'] = staffId;
    }
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    return data;
  }
}

class InfoModel {
  final String status;
  final int overtime;
  final int leave;

  InfoModel({
    required this.status,
    required this.overtime,
    required this.leave,
  });

  factory InfoModel.fromJson(Map<String, dynamic> json) {
    return InfoModel(
      status: json['status'],
      overtime: json['overtime'],
      leave: json['leave'],
    );
  }
}