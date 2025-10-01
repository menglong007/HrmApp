
class RemoteConfigModel {
  final String version;
  final bool forceUpdate;
  final String api;
  final String bucket;
  final String toVersion;

  RemoteConfigModel({
    required this.version,
    required this.forceUpdate,
    required this.api,
    required this.bucket,
    required this.toVersion,
  });

  factory RemoteConfigModel.fromJson(Map<String, dynamic> json) {
    return RemoteConfigModel(
      version: json['version'],
      forceUpdate: json['force_update'],
      api: json['api'],
      toVersion: json['to_version'],
      bucket: json['bucket'],
    );
  }
}