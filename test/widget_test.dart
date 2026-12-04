import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:neostate_laundromat/app.dart';

void main() {
  testWidgets('App renders foundation placeholder inside ProviderScope', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: App(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Neostate Laundromat'), findsOneWidget);
    expect(find.text('Architecture Foundation Ready'), findsOneWidget);
  });
}
