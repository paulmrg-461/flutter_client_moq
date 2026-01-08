import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_client_moq/main.dart';

void main() {
  testWidgets('Renderiza el listado de cámaras', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('MoQ CCTV Monitor'), findsOneWidget);
    expect(find.byIcon(Icons.videocam), findsWidgets);
  });
}
