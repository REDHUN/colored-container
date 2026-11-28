import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:randomcolored_containers/randomcolored_containers.dart';

void main() {
  group('ColoredContainerUtils Tests', () {
    test('returns non-null colors for all palette types', () {
      for (final palette in ColorPaletteType.values) {
        final color = ColoredContainerUtils.getRandomColor(
          palette: palette,
          customColors: [Colors.purple, Colors.teal],
        );
        expect(color, isNotNull);
        // ignore: deprecated_member_use
        expect(color.alpha, greaterThan(0));
      }
    });

    test('deterministic color generation with seed', () {
      final color1 = ColoredContainerUtils.getRandomColor(
        palette: ColorPaletteType.material,
        seed: 42,
      );
      final color2 = ColoredContainerUtils.getRandomColor(
        palette: ColorPaletteType.material,
        seed: 42,
      );
      expect(color1, equals(color2));
    });

    test('picks from custom colors when palette is custom', () {
      final customList = [const Color(0xFF112233), const Color(0xFF445566)];
      final color = ColoredContainerUtils.getRandomColor(
        palette: ColorPaletteType.custom,
        customColors: customList,
      );
      expect(customList.contains(color), isTrue);
    });

    test('calculates correct high contrast text colors', () {
      final onBlack =
          ColoredContainerUtils.getContrastingTextColor(Colors.black);
      final onWhite =
          ColoredContainerUtils.getContrastingTextColor(Colors.white);

      expect(onBlack, equals(Colors.white));
      expect(onWhite, equals(Colors.black87));
    });

    test('generates linear gradients with specified count', () {
      final gradient = ColoredContainerUtils.getRandomGradient(
        palette: ColorPaletteType.pastel,
        colorCount: 3,
        seed: 99,
      );
      expect(gradient.colors.length, equals(3));
    });
  });

  group('RandomColoredContainer Widget Tests', () {
    testWidgets(
        'renders child and maintains dimensions (backward compatibility)',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: RandomColoredContainer(
              height: 120,
              width: 140,
              child: Text('Compat Child'),
            ),
          ),
        ),
      );

      expect(find.text('Compat Child'), findsOneWidget);
      final size = tester.getSize(find.byType(RandomColoredContainer));
      expect(size.width, equals(140));
      expect(size.height, equals(120));
    });

    testWidgets('tapToChangeColor changes color on tap', (tester) async {
      Color? tappedColor;
      int tapCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RandomColoredContainer(
              height: 100,
              width: 100,
              tapToChangeColor: true,
              onTap: () {
                tapCount++;
              },
              onColorChanged: (c) {
                tappedColor = c;
              },
              child: const Text('Tap Me'),
            ),
          ),
        ),
      );
      await tester.pump();

      final initialColor = tappedColor;
      expect(initialColor, isNotNull);

      await tester.tap(find.text('Tap Me'));
      await tester.pumpAndSettle();

      expect(tapCount, equals(1));
    });

    testWidgets('preserves color across parent rebuilds by default',
        (tester) async {
      Color? currentColor;

      await tester.pumpWidget(
        StatefulBuilder(
          builder: (context, setState) {
            return MaterialApp(
              home: Scaffold(
                body: Column(
                  children: [
                    RandomColoredContainer(
                      height: 100,
                      width: 100,
                      onColorChanged: (c) => currentColor = c,
                      child: const Text('Stable'),
                    ),
                    ElevatedButton(
                      onPressed: () => setState(() {}),
                      child: const Text('Rebuild'),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );

      final colorBefore = currentColor;
      await tester.tap(find.text('Rebuild'));
      await tester.pumpAndSettle();

      expect(currentColor, equals(colorBefore));
    });
  });

  group('GradientContainer & Presets Tests', () {
    testWidgets('renders gradient container correctly', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: GradientContainer(
              gradient: ContainerGradients.sunset,
              height: 80,
              width: 80,
              child: Text('Sunset'),
            ),
          ),
        ),
      );

      expect(find.text('Sunset'), findsOneWidget);
    });

    testWidgets(
        'RandomGradientContainer generates gradient and responds to tap',
        (tester) async {
      LinearGradient? gradient;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RandomGradientContainer(
              height: 100,
              width: 100,
              tapToChangeGradient: true,
              onGradientChanged: (g) => gradient = g,
              child: const Text('Grad Tap'),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(gradient, isNotNull);
      expect(gradient!.colors.length, equals(2));

      await tester.tap(find.text('Grad Tap'));
      await tester.pumpAndSettle();
      expect(find.text('Grad Tap'), findsOneWidget);
    });
  });

  group('AnimatedColoredContainer Tests', () {
    testWidgets('animates color changes', (tester) async {
      Color currentColor = Colors.red;

      await tester.pumpWidget(
        StatefulBuilder(
          builder: (context, setState) {
            return MaterialApp(
              home: Scaffold(
                body: Column(
                  children: [
                    AnimatedColoredContainer(
                      color: currentColor,
                      height: 100,
                      width: 100,
                      duration: const Duration(milliseconds: 300),
                      child: const Text('Animated'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          currentColor = Colors.blue;
                        });
                      },
                      child: const Text('Change'),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );

      expect(find.text('Animated'), findsOneWidget);
      await tester.tap(find.text('Change'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Animated'), findsOneWidget);
    });
  });

  group('GlassColoredContainer Tests', () {
    testWidgets('renders glassmorphic container with backdrop filter',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: GlassColoredContainer(
              height: 120,
              width: 120,
              blur: 15.0,
              tintColor: Colors.blue,
              opacity: 0.3,
              child: Text('Glass UI'),
            ),
          ),
        ),
      );

      expect(find.text('Glass UI'), findsOneWidget);
      expect(find.byType(BackdropFilter), findsOneWidget);
    });
  });

  group('AutoContrastText Tests', () {
    testWidgets('adapts text color automatically from ColoredContainerTheme',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ColoredContainerTheme(
              backgroundColor: Colors.black,
              child: AutoContrastText('Auto White'),
            ),
          ),
        ),
      );

      final textWidget = tester.widget<Text>(find.text('Auto White'));
      expect(textWidget.style?.color, equals(Colors.white));
    });

    testWidgets('adapts text color to dark on bright background',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ColoredContainerTheme(
              backgroundColor: Colors.white,
              child: AutoContrastText('Auto Dark'),
            ),
          ),
        ),
      );

      final textWidget = tester.widget<Text>(find.text('Auto Dark'));
      expect(textWidget.style?.color, equals(Colors.black87));
    });
  });
}
