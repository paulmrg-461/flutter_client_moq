import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_client_moq/core/di/service_locator.dart' as di;
import 'package:flutter_client_moq/main.dart';
import 'package:get_it/get_it.dart';

void main() {
  setUp(() async {
    await GetIt.instance.reset();
    await di.init();
  });

  testWidgets('Renderiza el listado de cámaras', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle(); // Espera a que el Provider cargue los datos

    expect(find.text('MoQ CCTV Monitor'), findsOneWidget);
    // Verificar que al menos un ícono de cámara se muestra (lo que indica que la lista cargó)
    expect(find.byIcon(Icons.videocam), findsWidgets);
  });
}
