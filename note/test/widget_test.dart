import 'package:flutter_test/flutter_test.dart';
import 'package:notes_app/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('shows the notes app empty state', (WidgetTester tester) async {
    await tester.pumpWidget(const NotesApp());
    await tester.pump(const Duration(milliseconds: 1900));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('My Notes'), findsWidgets);
    expect(find.text('No notes yet'), findsOneWidget);
    expect(find.text('New Note'), findsOneWidget);
  });

  testWidgets('opens the create note editor', (WidgetTester tester) async {
    await tester.pumpWidget(const NotesApp());
    await tester.pump(const Duration(milliseconds: 1900));
    await tester.pump(const Duration(milliseconds: 500));

    await tester.tap(find.text('New Note'));
    await tester.pumpAndSettle();

    expect(find.text('Create a note'), findsOneWidget);
    expect(find.text('Save note'), findsOneWidget);
  });
}
