import 'package:flutter_test/flutter_test.dart';
import 'package:coin_hunter/main.dart';

void main() {
  testWidgets('App loads smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const GameApp());
    expect(find.text('Coin Hunter'), findsOneWidget);
  });
}
