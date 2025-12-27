// This is a basic Flutter widget test for Todo App.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:todo_app/main.dart';

void main() {
  // Initialize sqflite for testing
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  testWidgets('Todo app shows empty state initially', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());
    
    // Wait for the database to initialize and UI to load
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();

    // Verify that the app shows the title
    expect(find.text('My Todos'), findsOneWidget);
    // Verify that add button exists
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}
