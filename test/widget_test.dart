import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mushroom_guard/main.dart'; // Proje adın mushroom_guard ise

void main() {
  testWidgets('App starts smoke test', (WidgetTester tester) async {
    // Uygulamayı başlat (Senin main.dart yapına göre ayarladım)
    await tester.pumpWidget(const MaterialApp(
      home: SplashScreen(),
    ));

    // Ekranda 'Mushroom Guard' yazısını bulmasını bekle
    expect(find.text('Mushroom Guard'), findsOneWidget);
  });
}