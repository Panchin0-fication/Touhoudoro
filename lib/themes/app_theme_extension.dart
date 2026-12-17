import 'package:flutter/material.dart';

class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  final String backgroundImage;
  final Color cardColor;
  final Color secondaryTextColor;
  final Color accentColor;

  const AppThemeExtension({
    required this.accentColor,
    required this.backgroundImage,
    required this.cardColor,
    required this.secondaryTextColor,
  });

  @override
  AppThemeExtension copyWith({
    String? backgroundImage,
    Color? cardColor,
    Color? secondaryTextColor,
    Color? accentColor,
  }) {
    return AppThemeExtension(
      accentColor: accentColor ?? this.accentColor,
      backgroundImage: backgroundImage ?? this.backgroundImage,
      cardColor: cardColor ?? this.cardColor,
      secondaryTextColor: secondaryTextColor ?? this.secondaryTextColor,
    );
  }

  @override
  AppThemeExtension lerp(covariant AppThemeExtension? other, double t) {
    if (other == null) return this;

    return AppThemeExtension(
      backgroundImage: t < 0.5 ? backgroundImage : other.backgroundImage,
      cardColor: Color.lerp(cardColor, other.cardColor, t)!,
      secondaryTextColor: Color.lerp(
        secondaryTextColor,
        other.secondaryTextColor,
        t,
      )!,
      accentColor: Color.lerp(accentColor, other.accentColor, t)!,
    );
  }
}
