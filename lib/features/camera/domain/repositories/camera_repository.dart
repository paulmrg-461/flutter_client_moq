import '../entities/camera.dart';

abstract class CameraRepository {
  Future<List<Camera>> getCameras();
}
