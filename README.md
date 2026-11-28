# Random Colored Containers for Flutter

[![pub package](https://img.shields.io/badge/pub-v0.1.0-blue.svg)](https://pub.dev/packages/randomcolored_containers)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

A versatile, beautiful Flutter package for stylized containers with random colors, curated palettes, gradients, frosted glass (glassmorphism), smooth color animations, and automatic contrast text.

---

## ✨ Features

- 🎨 **Curated Color Palettes**: Choose from Material, Pastel, Neon, Warm, Cool, Dark, Light, or provide your own custom color list.
- 🌈 **Gradient Containers**: Built-in gradient presets (`sunset`, `ocean`, `aurora`, `neonGlow`, `cosmic`, etc.) or generate harmonious random gradients.
- 🪟 **Glassmorphism (Frosted Glass)**: `GlassColoredContainer` with customizable blur, opacity, tint color, and gradient borders.
- ⚡ **Interactive Tap-to-Change**: Tap any container to seamlessly randomize its color or gradient with callbacks.
- 🎬 **Animated & Color Cycling**: Smooth animated transitions between colors or continuous ambient color cycling.
- 👁️ **Auto-Contrast Text**: Automatically renders high-contrast white or black text based on the background color's luminance.
- 🛠️ **Full Container Styling**: Native support for `borderRadius`, `border`, `boxShadow`, `padding`, `margin`, `alignment`, `shape`, and `seed`.

---

## 📦 Installation

Add `randomcolored_containers` to your `pubspec.yaml`:

```yaml
dependencies:
  randomcolored_containers: ^0.1.0
```

Import it:

```dart
import 'package:randomcolored_containers/randomcolored_containers.dart';
```

---

## 🚀 Usage

### 1. Random Colored Container with Palettes

```dart
RandomColoredContainer(
  height: 120,
  width: 120,
  paletteType: ColorPaletteType.pastel,
  borderRadius: BorderRadius.circular(16),
  child: const Center(
    child: AutoContrastText('Pastel Container'),
  ),
)
```

Available palette types:
- `ColorPaletteType.material`
- `ColorPaletteType.pastel`
- `ColorPaletteType.neon`
- `ColorPaletteType.warm`
- `ColorPaletteType.cool`
- `ColorPaletteType.dark`
- `ColorPaletteType.light`
- `ColorPaletteType.custom` (via `customColors: [...]`)

---

### 2. Interactive Tap-to-Change

Tap to roll a new color with smooth callback notifications:

```dart
RandomColoredContainer(
  height: 100,
  width: double.infinity,
  tapToChangeColor: true,
  borderRadius: BorderRadius.circular(16),
  onColorChanged: (color) {
    print('New color: $color');
  },
  child: const Center(
    child: AutoContrastText('Tap to change my color!'),
  ),
)
```

---

### 3. Gradient Containers & Presets

Use pre-made designer gradients or dynamic random gradients:

```dart
// Using preset gradient
GradientContainer(
  height: 100,
  gradient: ContainerGradients.sunset,
  borderRadius: BorderRadius.circular(16),
  child: const Center(
    child: AutoContrastText('Sunset Preset'),
  ),
)

// Dynamic random gradient on tap
RandomGradientContainer(
  height: 100,
  tapToChangeGradient: true,
  borderRadius: BorderRadius.circular(16),
  child: const Center(
    child: AutoContrastText('Tap for new gradient'),
  ),
)
```

---

### 4. Glassmorphic Frosted Glass Container

```dart
GlassColoredContainer(
  height: 140,
  width: 280,
  blur: 15.0,
  opacity: 0.25,
  borderRadius: BorderRadius.circular(20),
  child: const Center(
    child: Text(
      'Frosted Glass',
      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
    ),
  ),
)
```

---

### 5. Animated & Color Cycling Containers

```dart
// Continuous color cycling
ColorCyclingContainer(
  height: 80,
  width: double.infinity,
  cycleDuration: const Duration(seconds: 3),
  borderRadius: BorderRadius.circular(16),
  child: const Center(
    child: AutoContrastText('Continuous Cycling'),
  ),
)
```

---

### 6. Auto-Contrast Text

Never worry about text illegibility on dark or light backgrounds. `AutoContrastText` automatically reads the background color from its ambient `ColoredContainerTheme` and adapts between white and dark text:

```dart
RandomColoredContainer(
  paletteType: ColorPaletteType.neon,
  child: const AutoContrastText('Always perfectly readable!'),
)
```

---

## 🧪 Testing

Run tests with Flutter:

```bash
flutter test
```

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
