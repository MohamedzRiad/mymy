import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/main.dart';

void main() {
  testWidgets('Loads the main screen with bottom navigation', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the HomeScreen is present.
    expect(find.byType(HomeScreen), findsOneWidget);

    // Verify that the BottomNavigationBar is present.
    expect(find.byType(BottomNavigationBar), findsOneWidget);

    // Verify that the five navigation tabs are present.
    expect(find.widgetWithText(BottomNavigationBar, 'Discover'), findsOneWidget);
    expect(find.widgetWithText(BottomNavigationBar, 'Messages'), findsOneWidget);
    expect(find.widgetWithText(BottomNavigationBar, 'Tracking'), findsOneWidget);
    expect(find.widgetWithText(BottomNavigationBar, 'Files'), findsOneWidget);
    expect(find.widgetWithText(BottomNavigationBar, 'Settings'), findsOneWidget);
  });
}
