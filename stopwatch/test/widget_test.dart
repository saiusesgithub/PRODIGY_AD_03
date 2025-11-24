
import 'package:flutter_test/flutter_test.dart';

import 'package:stopwatch/main.dart';

void main() {
  testWidgets('Stopwatch UI smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const StopwatchApp());

    // Verify that our timer starts at 00:00:00.
    expect(find.text('00:00:00'), findsOneWidget);

    // Verify buttons exist
    expect(find.text('START'), findsOneWidget);
    expect(find.text('PAUSE'), findsOneWidget);
    expect(find.text('RESET'), findsOneWidget);
  });
}
