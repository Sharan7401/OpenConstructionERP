import 'package:flutter_test/flutter_test.dart';
import 'package:arkis_construction_app/main.dart';

void main() {
  testWidgets('ARKiS Construction app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ArkisConstructionApp());
    expect(find.text('ARKiS Construction'), findsOneWidget);
  });
}
