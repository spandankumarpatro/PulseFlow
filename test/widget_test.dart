import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:pulseflow/main.dart';

void main() {
  testWidgets('PulseFlow app loads', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: PulseFlowApp(),
      ),
    );

    expect(find.text('PulseFlow'), findsOneWidget);
  });
}