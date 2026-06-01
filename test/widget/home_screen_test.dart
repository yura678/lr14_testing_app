import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lr14_testing_app/providers/task_provider.dart';
import 'package:lr14_testing_app/screens/home_screen.dart';
import 'package:provider/provider.dart';

Widget _wrap() {
  return ChangeNotifierProvider(
    create: (_) => TaskProvider(),
    child: const MaterialApp(home: HomeScreen()),
  );
}

void main() {
  testWidgets('порожній стан показує "No tasks"', (tester) async {
    await tester.pumpWidget(_wrap());
    expect(find.text('No tasks'), findsOneWidget);
  });

  testWidgets('додавання задачі через поле та кнопку', (tester) async {
    await tester.pumpWidget(_wrap());

    await tester.enterText(find.byType(TextField), 'Buy milk');
    await tester.tap(find.text('Add'));
    await tester.pump();

    expect(find.text('Buy milk'), findsOneWidget);
    expect(find.text('No tasks'), findsNothing);
  });

  testWidgets('toggle через Checkbox закреслює задачу', (tester) async {
    await tester.pumpWidget(_wrap());

    await tester.enterText(find.byType(TextField), 'Read book');
    await tester.tap(find.text('Add'));
    await tester.pump();

    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    final textWidget = tester.widget<Text>(find.text('Read book'));
    expect(textWidget.style?.decoration, TextDecoration.lineThrough);
  });
}
