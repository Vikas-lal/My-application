import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_application/main.dart';

void main() {
  testWidgets('Mini To-Do app smoke test', (WidgetTester tester) async {
    // App launch
    await tester.pumpWidget(const TodoApp());

    // App title check
    expect(find.text('Mini To-Do List'), findsOneWidget);

    // Initial tasks check
    expect(find.text('Dart basics seekhna'), findsOneWidget);
    expect(find.text('First Flutter app banana'), findsOneWidget);

    // Add new task
    await tester.enterText(
      find.byType(TextField),
      'Learn GitHub',
    );

    await tester.tap(find.text('Add'));
    await tester.pump();

    // New task check
    expect(find.text('Learn GitHub'), findsOneWidget);
  });
}