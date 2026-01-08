import '../../../../core/usecase/usecase.dart';
import '../entities/camera.dart';
import '../repositories/camera_repository.dart';

class GetCameras implements UseCase<List<Camera>, NoParams> {
  final CameraRepository repository;

  GetCameras(this.repository);

  @override
  Future<List<Camera>> call(NoParams params) async {
    return await repository.getCameras();
  }
}
