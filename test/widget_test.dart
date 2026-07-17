import 'package:flutter_test/flutter_test.dart';
import 'package:brandie_assignment/app/app.dart';

void main() {
  testWidgets('App renders smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const BrandieApp());
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(find.text('Smart Post'), findsOneWidget);
  });
}
