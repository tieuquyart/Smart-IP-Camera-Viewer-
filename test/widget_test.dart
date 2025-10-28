import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_ip_camera_viewer/main.dart';

void main() {
  testWidgets('App should build and show home screen', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const MyApp());
    
    // Wait for initial load
    await tester.pump();

    // Verify app title exists
    expect(find.text('Smart IP Camera Viewer'), findsOneWidget);

    // Verify FAB exists
    expect(find.byType(FloatingActionButton), findsOneWidget);
  });
}
