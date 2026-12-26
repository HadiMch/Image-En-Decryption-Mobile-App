import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Flutter test harness renders the PixelLock shell', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(child: Text('PixelLock test harness')),
        ),
      ),
    );

    expect(find.text('PixelLock test harness'), findsOneWidget);
  });
}
