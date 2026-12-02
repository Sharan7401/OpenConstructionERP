import 'package:flutter_test/flutter_test.dart';
import 'package:arkis_client_app/main.dart';

void main() {
  test('formatInr formats Indian rupee lakh/crore grouping', () {
    expect(formatInr(1234567), '₹12,34,567');
    expect(formatInr(500), '₹500');
  });

  testWidgets('ARKiS Client renders login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const ArkisClientApp());
    await tester.pumpAndSettle();
    expect(find.text('ARKiS Client'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });
}
