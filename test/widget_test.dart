import 'package:flutter_test/flutter_test.dart';
import 'package:simantab_app/main.dart';

void main() {
  testWidgets('SIMANTAB app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SimantabApp());
    expect(find.text('SIMANTAB'), findsOneWidget);
  });
}
