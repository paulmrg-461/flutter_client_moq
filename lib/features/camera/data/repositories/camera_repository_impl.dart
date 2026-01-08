import '../../domain/entities/camera.dart';
import '../../domain/repositories/camera_repository.dart';
import '../datasources/camera_local_datasource.dart';

class CameraRepositoryImpl implements CameraRepository {
  final CameraLocalDataSource localDataSource;

  CameraRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Camera>> getCameras() async {
    final models = await localDataSource.getCameras();
    return models; // CameraModel extends Camera, so this is valid valid covariance
  }
}
