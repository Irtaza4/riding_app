import 'dart:math' as math;

import 'package:flutter/material.dart';

class CarArtwork extends StatelessWidget {
  const CarArtwork({
    super.key,
    required this.color,
    this.hero = false,
    this.onTap,
  });

  final Color color;
  final bool hero;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomPaint(
        painter: _CarArtworkPainter(color: color, hero: hero),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _CarArtworkPainter extends CustomPainter {
  const _CarArtworkPainter({required this.color, required this.hero});

  final Color color;
  final bool hero;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    const design = Size(420, 190);
    final scale = math.min(
      size.width / design.width,
      size.height / design.height,
    );
    canvas.save();
    canvas.translate(
      (size.width - design.width * scale) / 2,
      (size.height - design.height * scale) / 2,
    );
    canvas.scale(scale);

    final body = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          color.withValues(alpha: .84),
          color,
          color.withValues(alpha: .68),
        ],
        stops: const [0, .46, 1],
      ).createShader(const Rect.fromLTWH(0, 0, 420, 180));
    final edge = Paint()
      ..color = const Color(0xFF1C1918).withValues(alpha: .76)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2;
    final glass = Paint()..color = const Color(0xFF25292D);
    final glassShine = Paint()
      ..color = const Color(0xFF84919A).withValues(alpha: .64);
    final dark = Paint()..color = const Color(0xFF171718);
    final tire = Paint()..color = const Color(0xFF151516);
    final rim = Paint()..color = const Color(0xFFC8C3BE);
    final highlight = Paint()..color = Colors.white.withValues(alpha: .34);
    final shadow = Paint()
      ..color = const Color(0x24090707)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);

    canvas.drawOval(const Rect.fromLTWH(47, 143, 337, 24), shadow);

    final silhouette = Path()
      ..moveTo(28, 128)
      ..quadraticBezierTo(35, 110, 68, 104)
      ..lineTo(112, 94)
      ..lineTo(159, 46)
      ..quadraticBezierTo(179, 27, 219, 26)
      ..lineTo(273, 30)
      ..quadraticBezierTo(297, 33, 319, 57)
      ..lineTo(355, 99)
      ..lineTo(388, 108)
      ..quadraticBezierTo(406, 113, 411, 130)
      ..lineTo(404, 145)
      ..lineTo(28, 145)
      ..quadraticBezierTo(17, 141, 28, 128)
      ..close();
    canvas.drawPath(silhouette, body);
    canvas.drawPath(silhouette, edge);

    final frontWindow = Path()
      ..moveTo(125, 91)
      ..lineTo(168, 49)
      ..quadraticBezierTo(181, 36, 204, 36)
      ..lineTo(219, 91)
      ..close();
    final sideWindow = Path()
      ..moveTo(227, 37)
      ..lineTo(267, 40)
      ..quadraticBezierTo(286, 42, 302, 62)
      ..lineTo(323, 94)
      ..lineTo(235, 91)
      ..close();
    canvas.drawPath(frontWindow, glass);
    canvas.drawPath(sideWindow, glass);
    canvas.drawLine(
      const Offset(179, 43),
      const Offset(193, 91),
      Paint()
        ..color = Colors.white.withValues(alpha: .18)
        ..strokeWidth = 2,
    );
    canvas.drawLine(
      const Offset(238, 42),
      const Offset(245, 92),
      Paint()
        ..color = Colors.white.withValues(alpha: .18)
        ..strokeWidth = 2,
    );
    canvas.drawPath(
      Path()
        ..moveTo(143, 80)
        ..lineTo(168, 52)
        ..quadraticBezierTo(181, 41, 191, 41)
        ..lineTo(201, 78)
        ..close(),
      glassShine,
    );

    canvas.drawLine(
      const Offset(47, 115),
      const Offset(110, 111),
      highlight..strokeWidth = 2,
    );
    canvas.drawLine(
      const Offset(326, 110),
      const Offset(374, 119),
      highlight..strokeWidth = 2,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(30, 119, 23, 7),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFFFFF1D3),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(391, 119, 15, 8),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFF5E1113),
    );
    canvas.drawPath(
      Path()
        ..moveTo(85, 142)
        ..lineTo(115, 142)
        ..lineTo(109, 149)
        ..lineTo(76, 149)
        ..close(),
      dark,
    );
    canvas.drawPath(
      Path()
        ..moveTo(342, 142)
        ..lineTo(379, 142)
        ..lineTo(387, 148)
        ..lineTo(349, 148)
        ..close(),
      dark,
    );

    for (final center in const [Offset(105, 143), Offset(329, 143)]) {
      canvas.drawCircle(center, 26, tire);
      canvas.drawCircle(center, 17, rim);
      canvas.drawCircle(center, 12, dark);
      for (var spoke = 0; spoke < 8; spoke++) {
        final angle = spoke * math.pi / 4;
        final start = center + Offset(math.cos(angle) * 5, math.sin(angle) * 5);
        final end = center + Offset(math.cos(angle) * 15, math.sin(angle) * 15);
        canvas.drawLine(
          start,
          end,
          Paint()
            ..color = const Color(0xFFE2DEDA)
            ..strokeWidth = 2,
        );
      }
      canvas.drawCircle(center, 4, rim);
    }

    if (hero) {
      canvas.drawOval(
        const Rect.fromLTWH(18, 114, 80, 29),
        Paint()..color = Colors.black.withValues(alpha: .09),
      );
      canvas.drawLine(
        const Offset(71, 109),
        const Offset(103, 103),
        Paint()
          ..color = Colors.white.withValues(alpha: .46)
          ..strokeWidth = 3,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _CarArtworkPainter oldDelegate) =>
      color != oldDelegate.color || hero != oldDelegate.hero;
}
