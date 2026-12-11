// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:tugas6mobile/main.dart';

void main() {
  testWidgets('Menampilkan halaman utama dan mengubah tampilan', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Angkringan Zacky'), findsOneWidget);
    expect(find.text('Daftar Menu'), findsOneWidget);
    expect(find.byTooltip('Tampilan Grid'), findsOneWidget);

    await tester.tap(find.byTooltip('Tampilan Grid'));
    await tester.pump();

    expect(find.byTooltip('Tampilan List'), findsOneWidget);
  });
}
