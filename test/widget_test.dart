import 'package:flutter_test/flutter_test.dart';
import 'package:spacenews/main.dart';

void main() {
  testWidgets('SpaceNewsApp smoke test', (WidgetTester tester) async {
    // Build aplikasi kita dan trigger frame pertama.
    await tester.pumpWidget(const SpaceNewsApp());

    // Memverifikasi bahwa aplikasi berhasil dirender tanpa crash
    expect(find.byType(SpaceNewsApp), findsOneWidget);
  });
}