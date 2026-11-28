import 'package:flutter_test/flutter_test.dart';
import 'package:example/main.dart';

void main() {
  testWidgets('Showcase screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ColoredContainersDemoApp());

    // Verify that the showcase screen renders correctly.
    expect(find.text('Colored Containers Showcase'), findsOneWidget);
    expect(find.text('1. Palette Variations'), findsOneWidget);
  });
}
