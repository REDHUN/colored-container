import 'package:flutter/material.dart';
import 'color_palette.dart';
import 'auto_contrast_text.dart';

/// A container that applies a random color from curated or custom palettes.
///
/// Supports interactive tap-to-change, borders, shadows, border radius,
/// and provides ambient [ColoredContainerTheme] to child widgets for auto-contrast.
class RandomColoredContainer extends StatefulWidget {
  /// Creates a [RandomColoredContainer] with optional styling and palettes.
  const RandomColoredContainer({
    super.key,
    this.height,
    this.width,
    this.child,
    this.paletteType = ColorPaletteType.material,
    this.customColors,
    this.preserveColorOnRebuild = true,
    this.seed,
    this.padding,
    this.margin,
    this.alignment,
    this.borderRadius,
    this.border,
    this.boxShadow,
    this.shape = BoxShape.rectangle,
    this.clipBehavior = Clip.none,
    this.tapToChangeColor = false,
    this.onTap,
    this.onColorChanged,
  });

  /// Height of the container. If null, sizes according to its child or constraints.
  final double? height;

  /// Width of the container. If null, sizes according to its child or constraints.
  final double? width;

  /// The child widget contained within.
  final Widget? child;

  /// The palette type to pick colors from. Defaults to [ColorPaletteType.material].
  final ColorPaletteType paletteType;

  /// Custom list of colors when [paletteType] is [ColorPaletteType.custom].
  final List<Color>? customColors;

  /// When true, maintains the generated color across parent rebuilds.
  final bool preserveColorOnRebuild;

  /// Optional seed for deterministic pseudo-random color generation.
  final int? seed;

  /// Empty space to inscribe inside the decoration.
  final EdgeInsetsGeometry? padding;

  /// Empty space to surround the container.
  final EdgeInsetsGeometry? margin;

  /// Align the child within the container.
  final AlignmentGeometry? alignment;

  /// If non-null, the corners of this container are rounded.
  final BorderRadiusGeometry? borderRadius;

  /// A border to draw around the container.
  final BoxBorder? border;

  /// A list of shadows cast by this container.
  final List<BoxShadow>? boxShadow;

  /// The shape to fill the background color into.
  final BoxShape shape;

  /// Clip behavior if borderRadius is applied.
  final Clip clipBehavior;

  /// If true, clicking/tapping the container regenerates a new color.
  final bool tapToChangeColor;

  /// Callback when the container is tapped.
  final VoidCallback? onTap;

  /// Callback triggered whenever the container color changes.
  final ValueChanged<Color>? onColorChanged;

  @override
  State<RandomColoredContainer> createState() => _RandomColoredContainerState();
}

class _RandomColoredContainerState extends State<RandomColoredContainer> {
  late Color _currentColor;

  @override
  void initState() {
    super.initState();
    _currentColor = _generateColor();
    if (widget.onColorChanged != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          widget.onColorChanged?.call(_currentColor);
        }
      });
    }
  }

  @override
  void didUpdateWidget(covariant RandomColoredContainer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.preserveColorOnRebuild ||
        widget.paletteType != oldWidget.paletteType ||
        widget.seed != oldWidget.seed) {
      _currentColor = _generateColor();
      if (widget.onColorChanged != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            widget.onColorChanged?.call(_currentColor);
          }
        });
      }
    }
  }

  Color _generateColor() {
    return ColoredContainerUtils.getRandomColor(
      palette: widget.paletteType,
      customColors: widget.customColors,
      seed: widget.seed,
    );
  }

  void _changeColor() {
    setState(() {
      _currentColor = _generateColor();
    });
    widget.onColorChanged?.call(_currentColor);
  }

  @override
  Widget build(BuildContext context) {
    Widget content = Container(
      height: widget.height,
      width: widget.width,
      margin: widget.margin,
      padding: widget.padding,
      alignment: widget.alignment,
      clipBehavior: widget.clipBehavior,
      decoration: BoxDecoration(
        color: _currentColor,
        borderRadius:
            widget.shape == BoxShape.circle ? null : widget.borderRadius,
        border: widget.border,
        boxShadow: widget.boxShadow,
        shape: widget.shape,
      ),
      child: widget.child,
    );

    if (widget.tapToChangeColor || widget.onTap != null) {
      content = GestureDetector(
        onTap: () {
          if (widget.tapToChangeColor) {
            _changeColor();
          }
          widget.onTap?.call();
        },
        behavior: HitTestBehavior.opaque,
        child: content,
      );
    }

    return ColoredContainerTheme(
      backgroundColor: _currentColor,
      child: content,
    );
  }
}
