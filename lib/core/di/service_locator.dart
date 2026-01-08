import 'package:get_it/get_it.dart';
import '../../features/camera/data/datasources/camera_local_datasource.dart';
import '../../features/camera/data/repositories/camera_repository_impl.dart';
import '../../features/camera/domain/repositories/camera_repository.dart';
import '../../features/camera/domain/usecases/generate_rtsp_url.dart';
import '../../features/camera/domain/usecases/get_cameras.dart';
import '../../features/camera/presentation/providers/camera_provider.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features - Camera
  // Provider
  sl.registerFactory(
    () => CameraProvider(
      getCamerasUseCase: sl(),
      generateRtspUrlUseCase: sl(),
    ),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetCameras(sl()));
  sl.registerLazySingleton(() => GenerateRtspUrl());

  // Repository
  sl.registerLazySingleton<CameraRepository>(
    () => CameraRepositoryImpl(localDataSource: sl()),
  );

  // Data Sources
  sl.registerLazySingleton<CameraLocalDataSource>(
    () => CameraLocalDataSourceImpl(),
  );
}
