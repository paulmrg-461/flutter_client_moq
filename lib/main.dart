import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

void main() {
  MediaKit.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MoQ Monitor',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const CameraListPage(),
    );
  }
}

class CameraListPage extends StatefulWidget {
  const CameraListPage({super.key});

  @override
  State<CameraListPage> createState() => _CameraListPageState();
}

class _CameraListPageState extends State<CameraListPage> {
  final List<_CameraEndpoint> _cameras = const [
    _CameraEndpoint(name: 'Cam 10 (SD)', host: '192.168.1.10', subtype: 1),
    _CameraEndpoint(name: 'Cam 10 (HD)', host: '192.168.1.10', subtype: 0),
    _CameraEndpoint(name: 'Cam 11 (SD)', host: '192.168.1.11', subtype: 1),
    _CameraEndpoint(name: 'Cam 11 (HD)', host: '192.168.1.11', subtype: 0),
    _CameraEndpoint(name: 'Cam 12 (SD)', host: '192.168.1.12', subtype: 1),
    _CameraEndpoint(name: 'Cam 12 (HD)', host: '192.168.1.12', subtype: 0),
  ];

  final TextEditingController _usernameController = TextEditingController(
    text: 'admin',
  );
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _channelController = TextEditingController(
    text: '1',
  );
  final TextEditingController _portController = TextEditingController(
    text: '554',
  );

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MoQ CCTV Monitor')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _usernameController,
                        decoration: const InputDecoration(
                          labelText: 'Usuario',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: 'Contraseña',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _channelController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Channel',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _portController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Puerto',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _cameras.length,
              itemBuilder: (context, index) {
                final cam = _cameras[index];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.videocam),
                    title: Text(cam.name),
                    subtitle: Text(cam.host),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      final username = _usernameController.text.trim();
                      final password = _passwordController.text;
                      final channel = int.tryParse(
                        _channelController.text.trim(),
                      );
                      final port = int.tryParse(_portController.text.trim());
                      if (username.isEmpty || channel == null || port == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Parámetros inválidos')),
                        );
                        return;
                      }

                      final uri = Uri(
                        scheme: 'rtsp',
                        userInfo: password.isEmpty
                            ? username
                            : '$username:$password',
                        host: cam.host,
                        port: port,
                        path: '/cam/realmonitor',
                        queryParameters: {
                          'channel': channel.toString(),
                          'subtype': cam.subtype.toString(),
                        },
                      );

                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => RtspPlayerPage(
                            title: cam.name,
                            url: uri.toString(),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CameraEndpoint {
  final String name;
  final String host;
  final int subtype;

  const _CameraEndpoint({
    required this.name,
    required this.host,
    required this.subtype,
  });
}

class RtspPlayerPage extends StatefulWidget {
  final String title;
  final String url;

  const RtspPlayerPage({super.key, required this.title, required this.url});

  @override
  State<RtspPlayerPage> createState() => _RtspPlayerPageState();
}

class _RtspPlayerPageState extends State<RtspPlayerPage> {
  late final Player _player;
  late final VideoController _controller;
  String? _error;

  @override
  void initState() {
    super.initState();
    _player = Player();
    _controller = VideoController(_player);
    _open();
  }

  Future<void> _open() async {
    try {
      await _player.open(Media(widget.url), play: true);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
      });
    }
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: _error != null
          ? Center(child: Text(_error!))
          : Center(
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Video(controller: _controller, fit: BoxFit.contain),
              ),
            ),
    );
  }
}
