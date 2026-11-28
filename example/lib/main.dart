import 'package:flutter/material.dart';
import 'package:randomcolored_containers/randomcolored_containers.dart';

void main() {
  runApp(const ColoredContainersDemoApp());
}

class ColoredContainersDemoApp extends StatelessWidget {
  const ColoredContainersDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Colored Containers Showcase',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const ShowcaseScreen(),
    );
  }
}

class ShowcaseScreen extends StatefulWidget {
  const ShowcaseScreen({super.key});

  @override
  State<ShowcaseScreen> createState() => _ShowcaseScreenState();
}

class _ShowcaseScreenState extends State<ShowcaseScreen> {
  Color? _interactiveColor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Colored Containers Showcase'),
        elevation: 2,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSectionHeader('1. Palette Variations'),
          const SizedBox(height: 8),
          const Text(
            'Generate containers styled with Material, Pastel, Neon, Warm, and Cool palettes:',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildPaletteCard('Material', ColorPaletteType.material),
                _buildPaletteCard('Pastel', ColorPaletteType.pastel),
                _buildPaletteCard('Neon', ColorPaletteType.neon),
                _buildPaletteCard('Warm', ColorPaletteType.warm),
                _buildPaletteCard('Cool', ColorPaletteType.cool),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildSectionHeader('2. Tap to Change Color'),
          const SizedBox(height: 8),
          const Text(
            'Tap the box below to generate a new color with automatic contrast text:',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 12),
          Center(
            child: RandomColoredContainer(
              height: 120,
              width: double.infinity,
              borderRadius: BorderRadius.circular(20),
              paletteType: ColorPaletteType.material,
              tapToChangeColor: true,
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
              alignment: Alignment.center,
              onColorChanged: (newColor) {
                setState(() {
                  _interactiveColor = newColor;
                });
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const AutoContrastText(
                    '👆 Tap Me!',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  if (_interactiveColor != null)
                    AutoContrastText(
                      // ignore: deprecated_member_use
                      'Hex: #${_interactiveColor!.value.toRadixString(16).toUpperCase()}',
                      style: const TextStyle(fontSize: 14),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSectionHeader('3. Gradient Containers'),
          const SizedBox(height: 8),
          const Text(
            'Curated presets and dynamic random gradients:',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: GradientContainer(
                  height: 100,
                  gradient: ContainerGradients.sunset,
                  borderRadius: BorderRadius.circular(16),
                  alignment: Alignment.center,
                  child: const AutoContrastText(
                    'Sunset',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GradientContainer(
                  height: 100,
                  gradient: ContainerGradients.ocean,
                  borderRadius: BorderRadius.circular(16),
                  alignment: Alignment.center,
                  child: const AutoContrastText(
                    'Ocean',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: RandomGradientContainer(
                  height: 100,
                  borderRadius: BorderRadius.circular(16),
                  tapToChangeGradient: true,
                  alignment: Alignment.center,
                  child: const AutoContrastText(
                    'Tap Random',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildSectionHeader('4. Glassmorphism (Frosted Glass)'),
          const SizedBox(height: 8),
          const Text(
            'Modern blur effect over vivid background imagery or patterns:',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 12),
          Stack(
            alignment: Alignment.center,
            children: [
              // Colorful background gradient
              Container(
                height: 160,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: ContainerGradients.neonGlow,
                ),
              ),
              // Frosted glass on top
              GlassColoredContainer(
                height: 120,
                width: 280,
                blur: 16.0,
                opacity: 0.25,
                borderRadius: BorderRadius.circular(20),
                alignment: Alignment.center,
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Frosted Glass',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Backdrop blur with translucent tint',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildSectionHeader('5. Smooth Animated Containers'),
          const SizedBox(height: 8),
          const Text(
            'Continuously cycles through colors smoothly or animates on change:',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 12),
          ColorCyclingContainer(
            height: 90,
            width: double.infinity,
            borderRadius: BorderRadius.circular(16),
            alignment: Alignment.center,
            cycleDuration: const Duration(seconds: 2),
            child: const AutoContrastText(
              'Smooth Continuous Color Cycling',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildPaletteCard(String name, ColorPaletteType type) {
    return Padding(
      padding: const EdgeInsets.only(right: 12.0),
      child: RandomColoredContainer(
        height: 100,
        width: 100,
        borderRadius: BorderRadius.circular(16),
        paletteType: type,
        alignment: Alignment.center,
        padding: const EdgeInsets.all(8),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
        child: AutoContrastText(
          name,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
        ),
      ),
    );
  }
}
