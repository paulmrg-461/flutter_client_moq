import 'package:equatable/equatable.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/camera.dart';

class GenerateRtspUrl implements UseCase<String, GenerateRtspUrlParams> {
  @override
  Future<String> call(GenerateRtspUrlParams params) async {
    final uri = Uri(
      scheme: 'rtsp',
      userInfo: params.password.isEmpty
          ? params.username
          : '${params.username}:${params.password}',
      host: params.camera.host,
      port: params.portOverride ?? params.camera.port,
      path: '/cam/realmonitor',
      queryParameters: {
        'channel': (params.channelOverride ?? params.camera.channel).toString(),
        'subtype': params.camera.subtype.toString(),
      },
    );
    return uri.toString();
  }
}

class GenerateRtspUrlParams extends Equatable {
  final Camera camera;
  final String username;
  final String password;
  final int? channelOverride;
  final int? portOverride;

  const GenerateRtspUrlParams({
    required this.camera,
    required this.username,
    required this.password,
    this.channelOverride,
    this.portOverride,
  });

  @override
  List<Object?> get props => [
    camera,
    username,
    password,
    channelOverride,
    portOverride,
  ];
}
