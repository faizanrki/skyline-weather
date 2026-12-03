import 'package:flutter_test/flutter_test.dart';
import 'package:weather/main.dart';

void main() {
  testWidgets('SkylineApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SkylineApp());
    expect(find.text('Find your forecast'), findsOneWidget);
  });
}
