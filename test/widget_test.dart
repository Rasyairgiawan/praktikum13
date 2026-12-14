import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:praktikum13/main.dart';

void main() {
  testWidgets('CRUD home page opens the add post form', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Demo CRUD client-server'), findsOneWidget);
    expect(find.text('Demo CRUD client-server di Flutter'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    expect(find.text('Tambah Post'), findsOneWidget);
    expect(find.text('Nama'), findsOneWidget);
    expect(find.text('Pekerjaan'), findsOneWidget);
  });
}
