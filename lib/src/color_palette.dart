import 'dart:math';
import 'package:flutter/material.dart';

/// Supported color palette types for colored containers.
enum ColorPaletteType {
  /// Standard Material Design primaries and shades.
  material,

  /// Soft, soothing pastel colors.
  pastel,

  /// High-energy electric neon colors.
  neon,

  /// Warm hues including reds, oranges, and warm ambers.
  warm,

  /// Cool hues including blues, teals, and cool greens.
  cool,

  /// Deep slate, charcoal, and dark tone colors.
  dark,

  /// Soft cream, off-white, and pale light colors.
  light,

  /// Custom user-provided color list.
  custom,
}

/// Utility class for generating random colors, gradients, and computing contrast.
class ColoredContainerUtils {
  ColoredContainerUtils._();

  static const List<int> _materialShades = [
    100,
    200,
    300,
    400,
    500,
    600,
    700,
    800,
    900,
  ];

  /// Curated soft pastel colors.
  static const List<Color> pastelColors = [
    Color(0xFFFFB3BA), // Pastel Pink
    Color(0xFFFFDFBA), // Pastel Peach
    Color(0xFFFFFFBA), // Pastel Yellow
    Color(0xFFBAFFC9), // Pastel Mint
    Color(0xFFBAE1FF), // Pastel Sky
    Color(0xFFE8C5FF), // Pastel Lavender
    Color(0xFFFFC6FF), // Pastel Rose
    Color(0xFFBDB2FF), // Pastel Periwinkle
    Color(0xFFCAFFBF), // Pastel Lime
    Color(0xFFFDFFB6), // Pastel Cream
    Color(0xFFFFD6A5), // Pastel Orange
  ];

  /// Curated vibrant neon colors.
  static const List<Color> neonColors = [
    Color(0xFF00F5D4), // Neon Teal
    Color(0xFF7B2CBF), // Neon Purple
    Color(0xFFFF007F), // Neon Pink
    Color(0xFF00BBF9), // Neon Cyan
    Color(0xFFF15BB5), // Neon Magenta
    Color(0xFFFEE440), // Neon Yellow
    Color(0xFF39FF14), // Neon Green
    Color(0xFFFF5400), // Neon Orange
    Color(0xFF9D4EDD), // Neon Violet
  ];

  /// Curated warm palette colors.
  static const List<Color> warmColors = [
    Color(0xFFE63946), // Red
    Color(0xFFF4A261), // Sandy Brown
    Color(0xFFE76F51), // Burnt Sienna
    Color(0xFFFF9F1C), // Bright Orange
    Color(0xFFFFBF69), // Warm Mellow
    Color(0xFFD90429), // Crimson
    Color(0xFFEF233C), // Fire Red
    Color(0xFFE07A5F), // Terracotta
    Color(0xFFF2CC8F), // Buff
  ];

  /// Curated cool palette colors.
  static const List<Color> coolColors = [
    Color(0xFF1D3557), // Prussian Blue
    Color(0xFF457B9D), // Steel Blue
    Color(0xFFA8DADC), // Ice Blue
    Color(0xFF2A9D8F), // Persian Green
    Color(0xFF0077B6), // Ocean Blue
    Color(0xFF0096C7), // Sky Blue
    Color(0xFF48CAE4), // Pale Azure
    Color(0xFF588157), // Sage Green
    Color(0xFF3A5A40), // Hunter Green
  ];

  /// Curated dark palette colors.
  static const List<Color> darkColors = [
    Color(0xFF1F2421),
    Color(0xFF212529),
    Color(0xFF343A40),
    Color(0xFF1B263B),
    Color(0xFF0D1B2A),
    Color(0xFF2B2D42),
    Color(0xFF14213D),
    Color(0xFF22223B),
    Color(0xFF283618),
  ];

  /// Curated light palette colors.
  static const List<Color> lightColors = [
    Color(0xFFF8F9FA),
    Color(0xFFE9ECEF),
    Color(0xFFF4F1DE),
    Color(0xFFFAF0CA),
    Color(0xFFEDF2F4),
    Color(0xFFF0EFEB),
    Color(0xFFE8EDDF),
    Color(0xFFF3E9DC),
  ];

  /// Generates a random color based on the selected [palette].
  ///
  /// If [palette] is [ColorPaletteType.custom], [customColors] must not be empty.
  /// If [seed] is supplied, random color selection will be deterministic.
  static Color getRandomColor({
    ColorPaletteType palette = ColorPaletteType.material,
    List<Color>? customColors,
    int? seed,
    Random? random,
  }) {
    final rng = random ?? (seed != null ? Random(seed) : Random());

    switch (palette) {
      case ColorPaletteType.material:
        final primary = Colors.primaries[rng.nextInt(Colors.primaries.length)];
        final shade = _materialShades[rng.nextInt(_materialShades.length)];
        return primary[shade] ?? primary;

      case ColorPaletteType.pastel:
        return pastelColors[rng.nextInt(pastelColors.length)];

      case ColorPaletteType.neon:
        return neonColors[rng.nextInt(neonColors.length)];

      case ColorPaletteType.warm:
        return warmColors[rng.nextInt(warmColors.length)];

      case ColorPaletteType.cool:
        return coolColors[rng.nextInt(coolColors.length)];

      case ColorPaletteType.dark:
        return darkColors[rng.nextInt(darkColors.length)];

      case ColorPaletteType.light:
        return lightColors[rng.nextInt(lightColors.length)];

      case ColorPaletteType.custom:
        if (customColors != null && customColors.isNotEmpty) {
          return customColors[rng.nextInt(customColors.length)];
        }
        return pastelColors[rng.nextInt(pastelColors.length)];
    }
  }

  /// Calculates a readable contrasting text color (typically black or white)
  /// based on the luminance of [backgroundColor].
  static Color getContrastingTextColor(
    Color backgroundColor, {
    Color lightColor = Colors.white,
    Color darkColor = Colors.black87,
    double threshold = 0.5,
  }) {
    final luminance = backgroundColor.computeLuminance();
    return luminance > threshold ? darkColor : lightColor;
  }

  /// Generates a random linear gradient from the given palette or colors.
  static LinearGradient getRandomGradient({
    ColorPaletteType palette = ColorPaletteType.material,
    List<Color>? customColors,
    int colorCount = 2,
    AlignmentGeometry begin = Alignment.topLeft,
    AlignmentGeometry end = Alignment.bottomRight,
    int? seed,
    Random? random,
  }) {
    final rng = random ?? (seed != null ? Random(seed) : Random());
    final count = colorCount < 2 ? 2 : colorCount;
    final colors = <Color>[];

    for (var i = 0; i < count; i++) {
      colors.add(getRandomColor(
        palette: palette,
        customColors: customColors,
        random: rng,
      ));
    }

    return LinearGradient(
      begin: begin,
      end: end,
      colors: colors,
    );
  }
}

/// Popular pre-defined gradient presets.
class ContainerGradients {
  ContainerGradients._();

  /// Vibrant orange-to-magenta linear gradient.
  static const LinearGradient sunset = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF512F), Color(0xFFDD2476)],
  );

  /// Deep blue-to-cyan ocean linear gradient.
  static const LinearGradient ocean = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2E3192), Color(0xFF1BFFFF)],
  );

  /// Neon cyan-to-mint aurora linear gradient.
  static const LinearGradient aurora = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF00C9FF), Color(0xFF92FE9D)],
  );

  /// Tri-color neon magenta, purple, and blue gradient.
  static const LinearGradient neonGlow = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF72585), Color(0xFF7209B7), Color(0xFF4CC9F0)],
  );

  /// Purple-to-indigo deep space gradient.
  static const LinearGradient cosmic = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
  );

  /// Lush green-to-mint emerald gradient.
  static const LinearGradient emerald = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0BA360), Color(0xFF3CBA92)],
  );

  /// Soft peach pastel gradient.
  static const LinearGradient peach = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFECD2), Color(0xFFFCB69F)],
  );

  /// Intense fiery red-to-amber gradient.
  static const LinearGradient fire = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF12711), Color(0xFFF5AF19)],
  );

  /// Midnight slate dark theme gradient.
  static const LinearGradient twilight = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
  );
}
