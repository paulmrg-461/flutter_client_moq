import '../../domain/entities/camera.dart';

class CameraModel extends Camera {
  const CameraModel({
    required super.id,
    required super.name,
    required super.host,
    required super.subtype,
    super.channel,
    super.port,
  });

  factory CameraModel.fromJson(Map<String, dynamic> json) {
    return CameraModel(
      id: json['id'],
      name: json['name'],
      host: json['host'],
      subtype: json['subtype'],
      channel: json['channel'] ?? 1,
      port: json['port'] ?? 554,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'host': host,
      'subtype': subtype,
      'channel': channel,
      'port': port,
    };
  }
}
