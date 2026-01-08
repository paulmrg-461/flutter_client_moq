import 'package:equatable/equatable.dart';

class Camera extends Equatable {
  final String id;
  final String name;
  final String host;
  final int subtype;
  final int channel;
  final int port;

  const Camera({
    required this.id,
    required this.name,
    required this.host,
    required this.subtype,
    this.channel = 1,
    this.port = 554,
  });

  @override
  List<Object> get props => [id, name, host, subtype, channel, port];
}
