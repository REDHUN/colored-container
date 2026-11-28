import 'dart:async';
import 'package:flutter/material.dart';
import 'color_palette.dart';
import 'auto_contrast_text.dart';

/// A container that smoothly animates color changes.
class AnimatedColoredContainer extends StatefulWidget {
  /// Creates an [AnimatedColoredContainer] that smoothly animates color transitions.
  const AnimatedColoredContainer({
    super.key,
    this.height,
    this.width,
    this.color,
    this.paletteType = ColorPaletteType.material,
    this.customColors,
    this.duration = const Duration(milliseconds: 500),
    this.curve = Curves.easeInOut,
    this.child,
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

  /// Height of the container.
  final double? height;

  /// Width of the container.
  final double? width;

  /// Specific color to animate to. If null, generates a random color from [paletteType].
  final Color? color;

  /// Palette type to pick colors from when [color] is not provided.
  final ColorPaletteType paletteType;

  /// Custom list of colors when [paletteType] is [ColorPaletteType.custom].
  final List<Color>? customColors;

  /// The duration of the color transition animation.
  final Duration duration;

  /// The curve of the animation transition.
  final Curve curve;

  /// The child widget contained within.
  final Widget? child;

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

  /// If true, clicking/tapping the container animates to a new random color.
  final bool tapToChangeColor;

  /// Callback when the container is tapped.
  final VoidCallback? onTap;

  /// Callback triggered whenever the container color changes.
  final ValueChanged<Color>? onColorChanged;

  @override
  State<AnimatedColoredContainer> createState() =>
      _AnimatedColoredContainerState();
}

class _AnimatedColoredContainerState extends State<AnimatedColoredContainer> {
  late Color _currentColor;

  @override
  void initState() {
    super.initState();
    _currentColor = widget.color ?? _generateColor();
    if (widget.onColorChanged != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          widget.onColorChanged?.call(_currentColor);
        }
      });
    }
  }

  @override
  void didUpdateWidget(covariant AnimatedColoredContainer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.color != null && widget.color != oldWidget.color) {
      _currentColor = widget.color!;
    }
  }

  Color _generateColor() {
    return ColoredContainerUtils.getRandomColor(
      palette: widget.paletteType,
      customColors: widget.customColors,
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
    Widget content = AnimatedContainer(
      duration: widget.duration,
      curve: widget.curve,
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

/// A container that continuously cycles smoothly through a list of colors.
class ColorCyclingContainer extends StatefulWidget {
  /// Creates a [ColorCyclingContainer] that continuously shifts colors over time.
  const ColorCyclingContainer({
    super.key,
    this.height,
    this.width,
    this.colors,
    this.paletteType = ColorPaletteType.pastel,
    this.cycleDuration = const Duration(seconds: 3),
    this.animationCurve = Curves.easeInOut,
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

  /// Height of the container.
  final double? height;

  /// Width of the container.
  final double? width;

  /// The list of colors to cycle through. If null, uses the selected [paletteType].
  final List<Color>? colors;

  /// Palette type to use if [colors] is not provided. Defaults to [ColorPaletteType.pastel].
  final ColorPaletteType paletteType;

  /// Duration of each color transition step.
  final Duration cycleDuration;

  /// The animation curve used during color transitions.
  final Curve animationCurve;

  /// The child widget contained within.
  final Widget? child;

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

  @override
  State<ColorCyclingContainer> createState() => _ColorCyclingContainerState();
}

class _ColorCyclingContainerState extends State<ColorCyclingContainer> {
  Timer? _timer;
  int _currentIndex = 0;
  late List<Color> _colorList;

  @override
  void initState() {
    super.initState();
    _initColors();
    _startCycling();
  }

  void _initColors() {
    if (widget.colors != null && widget.colors!.isNotEmpty) {
      _colorList = widget.colors!;
    } else {
      switch (widget.paletteType) {
        case ColorPaletteType.pastel:
          _colorList = ColoredContainerUtils.pastelColors;
          break;
        case ColorPaletteType.neon:
          _colorList = ColoredContainerUtils.neonColors;
          break;
        case ColorPaletteType.warm:
          _colorList = ColoredContainerUtils.warmColors;
          break;
        case ColorPaletteType.cool:
          _colorList = ColoredContainerUtils.coolColors;
          break;
        case ColorPaletteType.dark:
          _colorList = ColoredContainerUtils.darkColors;
          break;
        case ColorPaletteType.light:
          _colorList = ColoredContainerUtils.lightColors;
          break;
        default:
          _colorList = ColoredContainerUtils.pastelColors;
      }
    }
  }

  void _startCycling() {
    _timer = Timer.periodic(widget.cycleDuration, (_) {
      if (mounted && _colorList.isNotEmpty) {
        setState(() {
          _currentIndex = (_currentIndex + 1) % _colorList.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentColor =
        _colorList.isNotEmpty ? _colorList[_currentIndex] : Colors.transparent;

    return AnimatedColoredContainer(
      height: widget.height,
      width: widget.width,
      color: currentColor,
      duration: widget.cycleDuration,
      curve: widget.animationCurve,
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
  }
}
