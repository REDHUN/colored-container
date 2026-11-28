# Changelog

## 0.1.0

### Added
- **Curated Color Palettes**: Added `ColorPaletteType` supporting `material`, `pastel`, `neon`, `warm`, `cool`, `dark`, `light`, and `custom`.
- **Gradient Containers**:
  - Added `GradientContainer` and `RandomGradientContainer` with customizable alignments and stop counts.
  - Added `ContainerGradients` presets (e.g. `sunset`, `ocean`, `aurora`, `neonGlow`, `cosmic`, `emerald`, `peach`, `fire`, `twilight`).
- **Glassmorphic Frosted Glass Container**:
  - Added `GlassColoredContainer` with background backdrop blur, customizable tint opacity, and optional gradient/solid borders.
- **Animated & Cycling Containers**:
  - Added `AnimatedColoredContainer` with smooth color transitions and customizable curve and duration.
  - Added `ColorCyclingContainer` for continuous, smooth color shifting.
- **Interactive Tap-To-Change**:
  - Added `tapToChangeColor` and `tapToChangeGradient` to randomly change colors/gradients on tap.
  - Added `onColorChanged` and `onGradientChanged` callbacks.
- **Auto-Contrast Text**:
  - Added `AutoContrastText` widget and `ColoredContainerUtils.getContrastingTextColor` to ensure text is always legible against any background.
  - Ambient `ColoredContainerTheme` automatically passed down to child widgets.
- **Container Styling**:
  - Support for `borderRadius`, `border`, `boxShadow`, `shape`, `padding`, `margin`, `alignment`, and `clipBehavior`.
  - Added optional `seed` parameter for deterministic color generation.

### Fixed
- Fixed potential `null` color generation bug with Material shade index `0`.
- Fixed missing and failing test suite.
- Preserved colors across parent widget rebuilds with `preserveColorOnRebuild`.

## 0.0.1

- Initial release with basic `RandomColoredContainer`.
