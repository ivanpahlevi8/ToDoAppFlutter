import 'dart:ui' show PathMetric;

import 'package:flutter/material.dart';

/// A box with a dashed (- - - -) rounded border around [child].
///
/// Flutter's [Border] only supports solid lines, so the dashes are drawn
/// with a [CustomPainter] that walks along the rounded rectangle's outline.
///
/// ```dart
/// DashedBorderContainer(
///   color: customColor.dashboardTextSecondary!,
///   child: Text("No roles yet"),
/// )
/// ```
class DashedBorderContainer extends StatelessWidget {
  const DashedBorderContainer({
    super.key,
    required this.child,
    required this.color,
    this.strokeWidth = 1.2,
    this.dashLength = 6,
    this.gapLength = 4,
    this.radius = 12,
    this.padding = const EdgeInsets.all(16),
    this.backgroundColor,
    this.width,
  });

  final Widget child;
  final Color color;
  final double strokeWidth;

  /// Length of each dash and of the space between dashes.
  final double dashLength;
  final double gapLength;

  final double radius;
  final EdgeInsetsGeometry padding;
  final Color? backgroundColor;

  /// Pass `double.infinity` to stretch to the full width.
  final double? width;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      // painted on top of the child, so the border is never covered
      foregroundPainter: _DashedRRectPainter(
        color: color,
        strokeWidth: strokeWidth,
        dashLength: dashLength,
        gapLength: gapLength,
        radius: radius,
      ),
      child: Container(
        width: width,
        padding: padding,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(radius),
        ),
        child: child,
      ),
    );
  }
}

class _DashedRRectPainter extends CustomPainter {
  _DashedRRectPainter({
    required this.color,
    required this.strokeWidth,
    required this.dashLength,
    required this.gapLength,
    required this.radius,
  });

  final Color color;
  final double strokeWidth;
  final double dashLength;
  final double gapLength;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // inset by half the stroke so the line isn't clipped at the edges
    final double inset = strokeWidth / 2;
    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        inset,
        inset,
        size.width - strokeWidth,
        size.height - strokeWidth,
      ),
      Radius.circular(radius),
    );

    final Path outline = Path()..addRRect(rrect);

    // walk the outline and draw one dash, skip one gap, repeat
    for (final PathMetric metric in outline.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final double end = (distance + dashLength).clamp(0, metric.length);
        canvas.drawPath(metric.extractPath(distance, end), paint);
        distance += dashLength + gapLength;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedRRectPainter old) =>
      old.color != color ||
      old.strokeWidth != strokeWidth ||
      old.dashLength != dashLength ||
      old.gapLength != gapLength ||
      old.radius != radius;
}
