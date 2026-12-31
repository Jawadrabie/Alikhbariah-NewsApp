import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:newsappjs/dashboard/auth/login_screen.dart';

void main() {
  testWidgets('login is not submitted until both fields are filled', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardLoginScreen()));
    expect(find.byType(TextFormField), findsNWidgets(2));

    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();

    final fields = tester.stateList<FormFieldState<String>>(find.byType(TextFormField));
    expect(fields.every((field) => field.hasError), isTrue);
  });
}
