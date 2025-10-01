class BaseModel {
  BaseModel({
    required this.status,
    this.message,
    this.data,
  });

  factory BaseModel.fromJson(dynamic json) {
    return BaseModel(
      status: json['status'],
      message: json['message'],
      data: json['result'],
    );
  }

  final String status;
  String? message;
  dynamic data;
}

class BaseConfig {
  final String url;
  final String version;

  BaseConfig({
    required this.url,
    required this.version,
  });
}

