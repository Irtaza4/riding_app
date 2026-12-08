import 'package:flutter/material.dart';

/// Slides text cleanly up out of an invisible clip mask for an editorial reveal.
class MaskedTextReveal extends StatelessWidget {
  const MaskedTextReveal({
    super.key,
    required this.animation,
    required this.child,
  });

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, child) {
          final t = animation.value;
          return Opacity(
            opacity: t.clamp(0.0, 1.0),
            child: FractionalTranslation(
              translation: Offset(0, (1 - t) * 1.1),
              child: child,
            ),
          );
        },
        child: child,
      ),
    );
  }
}
