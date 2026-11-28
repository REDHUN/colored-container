import 'dart:ui';
import 'package:flutter/material.dart';
import 'auto_contrast_text.dart';

/// A modern frosted-glass container (Glassmorphism).
///
/// Blurs background content behind it and renders an optional translucent tint
/// with gradient or solid highlights.
class GlassColoredContainer extends StatelessWidget {
  /// Creates a frosted glass [GlassColoredContainer] with [blur] and translucent overlay.
  const GlassColoredContainer({
    super.key,
    this.height,
    this.width,
    this.blur = 10.0,
    this.tintColor = Colors.white,
    this.opacity = 0.2,
    this.borderRadius,
    this.borderColor,
    this.borderWidth = 1.0,
    this.borderGradient,
    this.child,
    this.padding,
    this.margin,
    this.alignment,
    this.boxShadow,
  });

  /// Height of the container.
  final double? height;

  /// Width of the container.
  final double? width;

  /// Blur intensity (sigmaX and sigmaY). Defaults to 10.0.
  final double blur;

  /// Base color for the translucent glass overlay. Defaults to [Colors.white].
  final Color tintColor;

  /// Opacity of the tint layer, from 0.0 to 1.0. Defaults to 0.2.
  final double opacity;

  /// Corner radius for the glass panel.
  final BorderRadius? borderRadius;

  /// Optional border color.
  final Color? borderColor;

  /// Border width. Defaults to 1.0.
  final double borderWidth;

  /// Optional gradient for the border, creating a glass specular reflection.
  final Gradient? borderGradient;

  /// The child widget.
  final Widget? child;

  /// Padding inside the glass container.
  final EdgeInsetsGeometry? padding;

  /// Margin outside the glass container.
  final EdgeInsetsGeometry? margin;

  /// Alignment of the child.
  final AlignmentGeometry? alignment;

  /// Box shadows under the glass pane.
  final List<BoxShadow>? boxShadow;

  @override
  Widget build(BuildContext context) {
    final effectiveRadius = borderRadius ?? BorderRadius.circular(16.0);
    // ignore: deprecated_member_use
    final effectiveBorderColor = borderColor ?? Colors.white.withOpacity(0.3);
    // ignore: deprecated_member_use
    final glassColor = tintColor.withOpacity(opacity);

    Widget innerBox = Container(
      padding: padding,
      alignment: alignment,
      decoration: BoxDecoration(
        color: glassColor,
        borderRadius: effectiveRadius,
        border: borderGradient == null
            ? Border.all(
                color: effectiveBorderColor,
                width: borderWidth,
              )
            : null,
      ),
      child: child,
    );

    // If border gradient is supplied, draw gradient border
    if (borderGradient != null) {
      innerBox = Container(
        decoration: BoxDecoration(
          borderRadius: effectiveRadius,
          gradient: borderGradient,
        ),
        padding: EdgeInsets.all(borderWidth),
        child: Container(
          padding: padding,
          alignment: alignment,
          decoration: BoxDecoration(
            color: glassColor,
            borderRadius: BorderRadius.all(
              Radius.circular(
                (effectiveRadius.topLeft.x - borderWidth)
                    .clamp(0.0, double.infinity),
              ),
            ),
          ),
          child: child,
        ),
      );
    }

    Widget glass = ClipRRect(
      borderRadius: effectiveRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: innerBox,
      ),
    );

    if (boxShadow != null) {
      glass = Container(
        decoration: BoxDecoration(
          borderRadius: effectiveRadius,
          boxShadow: boxShadow,
        ),
        child: glass,
      );
    }

    return ColoredContainerTheme(
      backgroundColor: tintColor,
      child: Container(
        height: height,
        width: width,
        margin: margin,
        child: glass,
      ),
    );
  }
}
