```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_application/main.dart';

void main() {
  testWidgets('Mini To-Do app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    expect(find.text('Mini To-Do List'), findsOneWidget);

    expect(find.text('Dart basics seekhna'), findsOneWidget);
    expect(find.text('First Flutter app banana'), findsOneWidget);

    await tester.enterText(
      find.byType(TextField),
      'Learn GitHub',
    );

    await tester.tap(find.text('Add'));
    await tester.pump();

    expect(find.text('Learn GitHub'), findsOneWidget);
  });
}
```