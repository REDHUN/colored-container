import 'package:flutter/material.dart';
import 'color_palette.dart';

/// Provides ambient background color information to descendant widgets.
class ColoredContainerTheme extends InheritedWidget {
  /// Creates a [ColoredContainerTheme] providing ambient [backgroundColor].
  const ColoredContainerTheme({
    super.key,
    required this.backgroundColor,
    required super.child,
  });

  /// The ambient background color supplied by the nearest container.
  final Color backgroundColor;

  /// Retrieves the ambient [Color] from the nearest ancestor [ColoredContainerTheme],
  /// or null if none is found.
  static Color? maybeOf(BuildContext context) {
    final theme =
        context.dependOnInheritedWidgetOfExactType<ColoredContainerTheme>();
    return theme?.backgroundColor;
  }

  /// Retrieves the ambient [Color] from the nearest ancestor [ColoredContainerTheme].
  /// Throws an assertion error if not found.
  static Color of(BuildContext context) {
    final color = maybeOf(context);
    assert(color != null, 'No ColoredContainerTheme found in context');
    return color!;
  }

  @override
  bool updateShouldNotify(ColoredContainerTheme oldWidget) {
    return backgroundColor != oldWidget.backgroundColor;
  }
}

/// A [Text] widget that automatically adapts its font color
/// to ensure high contrast and readability against its background.
///
/// It checks [backgroundColor] parameter first, and if null, reads
/// from ambient [ColoredContainerTheme] or default theme canvasColor.
class AutoContrastText extends StatelessWidget {
  /// Creates an [AutoContrastText] widget.
  const AutoContrastText(
    this.text, {
    super.key,
    this.backgroundColor,
    this.style,
    this.lightColor = Colors.white,
    this.darkColor = Colors.black87,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.softWrap,
  });

  /// The text string to display.
  final String text;

  /// Explicit background color to evaluate contrast against.
  /// If null, the ambient [ColoredContainerTheme] is used.
  final Color? backgroundColor;

  /// Text style to apply. The calculated contrast color will override
  /// the color unless explicitly defined.
  final TextStyle? style;

  /// High-contrast color to use when background is dark. Defaults to [Colors.white].
  final Color lightColor;

  /// High-contrast color to use when background is bright. Defaults to [Colors.black87].
  final Color darkColor;

  /// How the text should be aligned horizontally.
  final TextAlign? textAlign;

  /// How visual overflow should be handled.
  final TextOverflow? overflow;

  /// An optional maximum number of lines for the text to span.
  final int? maxLines;

  /// Whether the text should break at soft line breaks.
  final bool? softWrap;

  @override
  Widget build(BuildContext context) {
    final effectiveBg = backgroundColor ??
        ColoredContainerTheme.maybeOf(context) ??
        Theme.of(context).canvasColor;

    final contrastColor = ColoredContainerUtils.getContrastingTextColor(
      effectiveBg,
      lightColor: lightColor,
      darkColor: darkColor,
    );

    final effectiveStyle = (style ?? const TextStyle()).copyWith(
      color: style?.color ?? contrastColor,
    );

    return Text(
      text,
      style: effectiveStyle,
      textAlign: textAlign,
      overflow: overflow,
      maxLines: maxLines,
      softWrap: softWrap,
    );
  }
}
