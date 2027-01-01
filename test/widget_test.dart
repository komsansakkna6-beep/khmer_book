import 'package:flutter_test/flutter_test.dart';
import 'package:khmer_book/main.dart';

void main() {
  testWidgets('KhmerBookApp builds smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const KhmerBookApp());
    expect(find.byType(KhmerBookApp), findsOneWidget);
  });
}