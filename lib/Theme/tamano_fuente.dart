import 'package:flutter/material.dart';

enum FontSizeOption { small, medium, large }

extension FontSizeExtension on FontSizeOption {
  double get baseSize {
    switch (this) {
      case FontSizeOption.small:
        return 12.0;
      case FontSizeOption.medium:
        return 16.0;
      case FontSizeOption.large:
        return 20.0;
    }
  }

  String get label {
    switch (this) {
      case FontSizeOption.small:
        return 'Pequeño';
      case FontSizeOption.medium:
        return 'Mediano';
      case FontSizeOption.large:
        return 'Grande';
    }
  }
}

class ResponsiveDimensions {
  static const double designWidth = 390.0;
  static const double designHeight = 844.0;

  static double scale(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return (width / designWidth).clamp(0.85, 1.15);
  }

  static double horizontal(BuildContext context, double value) {
    return value * scale(context);
  }

  static double vertical(BuildContext context, double value) {
    return value * scale(context);
  }

  static double size(BuildContext context, double value) {
    return value * scale(context);
  }

  static double spacing(BuildContext context, double value) {
    return value * scale(context);
  }

  static double radius(BuildContext context, double value) {
    return value * scale(context);
  }

  static double iconSize(BuildContext context, double value) {
    return value * scale(context);
  }

  static double effectiveFontSize(BuildContext context, FontSizeOption option) {
    return option.baseSize * scale(context);
  }

  static double cardHeight(BuildContext context, FontSizeOption option) {
    final responsiveScale = scale(context);

    final extraHeight = switch (option) {
      FontSizeOption.small => 0.0,
      FontSizeOption.medium => 8.0,
      FontSizeOption.large => 18.0,
    };

    return (145 * responsiveScale + extraHeight).clamp(125.0, 185.0);
  }
}
