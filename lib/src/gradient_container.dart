import 'package:flutter/material.dart';
import 'color_palette.dart';
import 'auto_contrast_text.dart';

/// A container decorated with a gradient.
///
/// Can be used directly with preset [ContainerGradients] or any custom gradient.
class GradientContainer extends StatelessWidget {
  /// Creates a [GradientContainer] decorated with [gradient].
  const GradientContainer({
    super.key,
    required this.gradient,
    this.height,
    this.width,
    this.child,
    this.padding,
    this.margin,
    this.alignment,
    this.borderRadius,
    this.border,
    this.boxShadow,
    this.shape = BoxShape.rectangle,
    this.clipBehavior = Clip.none,
  });

  /// The gradient to use for filling the container.
  final Gradient gradient;

  /// Height of the container.
  final double? height;

  /// Width of the container.
  final double? width;

  /// The child widget.
  final Widget? child;

  /// Padding inside the container.
  final EdgeInsetsGeometry? padding;

  /// Margin outside the container.
  final EdgeInsetsGeometry? margin;

  /// Alignment of the child.
  final AlignmentGeometry? alignment;

  /// Border radius of the container.
  final BorderRadiusGeometry? borderRadius;

  /// Border for the container.
  final BoxBorder? border;

  /// Shadows cast by this container.
  final List<BoxShadow>? boxShadow;

  /// Box shape (rectangle or circle).
  final BoxShape shape;

  /// Clip behavior.
  final Clip clipBehavior;

  @override
  Widget build(BuildContext context) {
    final firstColor =
        gradient.colors.isNotEmpty ? gradient.colors.first : Colors.transparent;

    return ColoredContainerTheme(
      backgroundColor: firstColor,
      child: Container(
        height: height,
        width: width,
        margin: margin,
        padding: padding,
        alignment: alignment,
        clipBehavior: clipBehavior,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: shape == BoxShape.circle ? null : borderRadius,
          border: border,
          boxShadow: boxShadow,
          shape: shape,
        ),
        child: child,
      ),
    );
  }
}

/// A container that generates a random multi-color gradient.
class RandomGradientContainer extends StatefulWidget {
  /// Creates a [RandomGradientContainer] with random multi-color gradient.
  const RandomGradientContainer({
    super.key,
    this.height,
    this.width,
    this.child,
    this.paletteType = ColorPaletteType.material,
    this.customColors,
    this.colorCount = 2,
    this.begin = Alignment.topLeft,
    this.end = Alignment.bottomRight,
    this.preserveGradientOnRebuild = true,
    this.seed,
    this.padding,
    this.margin,
    this.alignment,
    this.borderRadius,
    this.border,
    this.boxShadow,
    this.shape = BoxShape.rectangle,
    this.clipBehavior = Clip.none,
    this.tapToChangeGradient = false,
    this.onTap,
    this.onGradientChanged,
  });

  /// Height of the container.
  final double? height;

  /// Width of the container.
  final double? width;

  /// The child widget.
  final Widget? child;

  /// Palette type from which colors are selected.
  final ColorPaletteType paletteType;

  /// Custom list of colors when [paletteType] is [ColorPaletteType.custom].
  final List<Color>? customColors;

  /// Number of colors to include in the linear gradient.
  final int colorCount;

  /// Starting alignment for the linear gradient.
  final AlignmentGeometry begin;

  /// Ending alignment for the linear gradient.
  final AlignmentGeometry end;

  /// When true, maintains the generated gradient across parent rebuilds.
  final bool preserveGradientOnRebuild;

  /// Optional seed for deterministic pseudo-random gradient generation.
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

  /// The shape to fill the background gradient into.
  final BoxShape shape;

  /// Clip behavior if borderRadius is applied.
  final Clip clipBehavior;

  /// If true, tapping regenerates a new gradient.
  final bool tapToChangeGradient;

  /// Callback when container is tapped.
  final VoidCallback? onTap;

  /// Callback triggered whenever the gradient changes.
  final ValueChanged<LinearGradient>? onGradientChanged;

  @override
  State<RandomGradientContainer> createState() =>
      _RandomGradientContainerState();
}

class _RandomGradientContainerState extends State<RandomGradientContainer> {
  late LinearGradient _currentGradient;

  @override
  void initState() {
    super.initState();
    _currentGradient = _generateGradient();
    if (widget.onGradientChanged != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          widget.onGradientChanged?.call(_currentGradient);
        }
      });
    }
  }

  @override
  void didUpdateWidget(covariant RandomGradientContainer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.preserveGradientOnRebuild ||
        widget.paletteType != oldWidget.paletteType ||
        widget.seed != oldWidget.seed ||
        widget.colorCount != oldWidget.colorCount) {
      _currentGradient = _generateGradient();
      if (widget.onGradientChanged != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            widget.onGradientChanged?.call(_currentGradient);
          }
        });
      }
    }
  }

  LinearGradient _generateGradient() {
    return ColoredContainerUtils.getRandomGradient(
      palette: widget.paletteType,
      customColors: widget.customColors,
      colorCount: widget.colorCount,
      begin: widget.begin,
      end: widget.end,
      seed: widget.seed,
    );
  }

  void _changeGradient() {
    setState(() {
      _currentGradient = _generateGradient();
    });
    widget.onGradientChanged?.call(_currentGradient);
  }

  @override
  Widget build(BuildContext context) {
    Widget content = GradientContainer(
      gradient: _currentGradient,
      height: widget.height,
      width: widget.width,
      padding: widget.padding,
      margin: widget.margin,
      alignment: widget.alignment,
      borderRadius: widget.borderRadius,
      border: widget.border,
      boxShadow: widget.boxShadow,
      shape: widget.shape,
      clipBehavior: widget.clipBehavior,
      child: widget.child,
    );

    if (widget.tapToChangeGradient || widget.onTap != null) {
      content = GestureDetector(
        onTap: () {
          if (widget.tapToChangeGradient) {
            _changeGradient();
          }
          widget.onTap?.call();
        },
        behavior: HitTestBehavior.opaque,
        child: content,
      );
    }

    return content;
  }
}
