import '../models/camera_model.dart';

abstract class CameraLocalDataSource {
  Future<List<CameraModel>> getCameras();
}

class CameraLocalDataSourceImpl implements CameraLocalDataSource {
  @override
  Future<List<CameraModel>> getCameras() async {
    // Simulating local DB or Config fetch
    return const [
      CameraModel(id: 'cam-10', name: 'Cam 10 (SD)', host: '192.168.1.10', subtype: 1),
      CameraModel(id: 'cam-10hd', name: 'Cam 10 (HD)', host: '192.168.1.10', subtype: 0),
      CameraModel(id: 'cam-11', name: 'Cam 11 (SD)', host: '192.168.1.11', subtype: 1),
      CameraModel(id: 'cam-11hd', name: 'Cam 11 (HD)', host: '192.168.1.11', subtype: 0),
      CameraModel(id: 'cam-12', name: 'Cam 12 (SD)', host: '192.168.1.12', subtype: 1),
      CameraModel(id: 'cam-12hd', name: 'Cam 12 (HD)', host: '192.168.1.12', subtype: 0),
    ];
  }
}
