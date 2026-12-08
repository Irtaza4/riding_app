import 'dart:ui';

import 'package:flutter/material.dart';

import '../../theme/carvia_theme.dart';

/// Frosted glass container with BackdropFilter blur and a crisp 0.5px hairline border.
class FrostedGlass extends StatelessWidget {
  const FrostedGlass({
    super.key,
    required this.child,
    this.borderRadius = const BorderRadius.all(Radius.circular(24)),
    this.blurSigma = 14.0,
    this.color = const Color(0xCCFFFFFF),
    this.borderColor = CarviaColors.hairlineLight,
    this.padding,
    this.width,
    this.height,
    this.boxShadow,
  });

  final Widget child;
  final BorderRadius borderRadius;
  final double blurSigma;
  final Color color;
  final Color borderColor;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final double? height;
  final List<BoxShadow>? boxShadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: boxShadow,
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: color,
              borderRadius: borderRadius,
              border: Border.all(color: borderColor, width: 0.5),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
