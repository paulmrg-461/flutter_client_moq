import 'package:flutter/material.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/camera.dart';
import '../../domain/usecases/generate_rtsp_url.dart';
import '../../domain/usecases/get_cameras.dart';

class CameraProvider extends ChangeNotifier {
  final GetCameras getCamerasUseCase;
  final GenerateRtspUrl generateRtspUrlUseCase;

  List<Camera> _cameras = [];
  bool _isLoading = false;

  List<Camera> get cameras => _cameras;
  bool get isLoading => _isLoading;

  // Form State
  final TextEditingController usernameController = TextEditingController(text: 'admin');
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController channelController = TextEditingController(text: '1');
  final TextEditingController portController = TextEditingController(text: '554');

  CameraProvider({
    required this.getCamerasUseCase,
    required this.generateRtspUrlUseCase,
  });

  Future<void> loadCameras() async {
    _isLoading = true;
    notifyListeners();

    try {
      _cameras = await getCamerasUseCase(NoParams());
    } catch (e) {
      debugPrint('Error loading cameras: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> getStreamUrl(Camera camera) async {
    final username = usernameController.text.trim();
    final channel = int.tryParse(channelController.text.trim());
    final port = int.tryParse(portController.text.trim());

    if (username.isEmpty || channel == null || port == null) {
      return null;
    }

    return await generateRtspUrlUseCase(GenerateRtspUrlParams(
      camera: camera,
      username: username,
      password: passwordController.text,
      channelOverride: channel,
      portOverride: port,
    ));
  }
  
  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    channelController.dispose();
    portController.dispose();
    super.dispose();
  }
}
