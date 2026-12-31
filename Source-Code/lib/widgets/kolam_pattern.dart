import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Subtle pulli-kolam inspired geometric diamond & dot lattice overlay.
class KolamBackdrop extends StatelessWidget {
  const KolamBackdrop({
    super.key,
    required this.child,
    this.patternColor,
    this.opacity = 0.14,
  });

  final Widget child;
  final Color? patternColor;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    final tint = (patternColor ?? Theme.of(context).colorScheme.primary)
        .withValues(alpha: opacity);

    return CustomPaint(
      painter: _KolamLatticePainter(color: tint),
      child: child,
    );
  }
}

class _KolamLatticePainter extends CustomPainter {
  const _KolamLatticePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;

    final dot = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    const double step = 36;
    for (double y = step / 2; y < size.height + step; y += step) {
      for (double x = step / 2; x < size.width + step; x += step) {
        final diamond = Path()
          ..moveTo(x, y - 12)
          ..lineTo(x + 12, y)
          ..lineTo(x, y + 12)
          ..lineTo(x - 12, y)
          ..close();
        canvas.drawPath(diamond, stroke);
        canvas.drawCircle(Offset(x, y), 2.1, dot);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _KolamLatticePainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

/// Ornamental zari / toran inspired horizontal divider with central diamond motif.
class TempleBorderDivider extends StatelessWidget {
  const TempleBorderDivider({
    super.key,
    this.color,
    this.verticalPadding = 16,
  });

  final Color? color;
  final double verticalPadding;

  @override
  Widget build(BuildContext context) {
    final lineColor = color ?? Theme.of(context).colorScheme.secondary;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: verticalPadding),
      child: SizedBox(
        height: 16,
        width: double.infinity,
        child: CustomPaint(
          painter: _TempleBorderPainter(
            color: lineColor.withValues(alpha: 0.72),
            subtleColor: lineColor.withValues(alpha: 0.35),
          ),
        ),
      ),
    );
  }
}

class _TempleBorderPainter extends CustomPainter {
  const _TempleBorderPainter({
    required this.color,
    required this.subtleColor,
  });

  final Color color;
  final Color subtleColor;

  @override
  void paint(Canvas canvas, Size size) {
    final midY = size.height / 2;
    final midX = size.width / 2;

    final linePaint = Paint()
      ..color = subtleColor
      ..strokeWidth = 1.1;

    final motifPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    canvas.drawLine(Offset(0, midY), Offset(midX - 30, midY), linePaint);
    canvas.drawLine(Offset(midX + 30, midY), Offset(size.width, midY), linePaint);

    // Central lotus-diamond motif
    final centerDiamond = Path()
      ..moveTo(midX, midY - 6)
      ..lineTo(midX + 6, midY)
      ..lineTo(midX, midY + 6)
      ..lineTo(midX - 6, midY)
      ..close();
    canvas.drawPath(centerDiamond, motifPaint);
    canvas.drawCircle(Offset(midX, midY), 1.8, fillPaint);

    // Flanking pulli dots and mini diamonds
    for (final sign in const [-1.0, 1.0]) {
      final dx = midX + sign * 18;
      canvas.drawCircle(Offset(dx, midY), 2.0, fillPaint);
      canvas.drawCircle(Offset(midX + sign * 30, midY), 1.5, fillPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _TempleBorderPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.subtleColor != subtleColor;
  }
}

/// Crisp vector lotus-mandala emblem symbolizing Marabu (heritage) & harmony.
class MandalaBadge extends StatelessWidget {
  const MandalaBadge({
    super.key,
    this.size = 48,
    this.primaryColor,
    this.accentColor,
  });

  final double size;
  final Color? primaryColor;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _MandalaPainter(
          primary: primaryColor ?? colors.primary,
          accent: accentColor ?? colors.secondary,
        ),
      ),
    );
  }
}

class _MandalaPainter extends CustomPainter {
  const _MandalaPainter({
    required this.primary,
    required this.accent,
  });

  final Color primary;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.shortestSide / 2;

    // Soft circular background wash
    canvas.drawCircle(
      center,
      radius,
      Paint()..color = primary.withValues(alpha: 0.14),
    );

    // Outer decorative ring
    canvas.drawCircle(
      center,
      radius * 0.9,
      Paint()
        ..color = accent.withValues(alpha: 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );

    // 8 lotus petals around center
    final petalPaint = Paint()
      ..color = primary.withValues(alpha: 0.88)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    const petalCount = 8;
    for (int i = 0; i < petalCount; i++) {
      final angle = (i * 2 * math.pi) / petalCount;
      final tip = Offset(
        center.dx + math.cos(angle) * radius * 0.72,
        center.dy + math.sin(angle) * radius * 0.72,
      );
      final left = Offset(
        center.dx + math.cos(angle - 0.34) * radius * 0.36,
        center.dy + math.sin(angle - 0.34) * radius * 0.36,
      );
      final right = Offset(
        center.dx + math.cos(angle + 0.34) * radius * 0.36,
        center.dy + math.sin(angle + 0.34) * radius * 0.36,
      );
      final petal = Path()
        ..moveTo(center.dx, center.dy)
        ..quadraticBezierTo(left.dx, left.dy, tip.dx, tip.dy)
        ..quadraticBezierTo(right.dx, right.dy, center.dx, center.dy);
      canvas.drawPath(petal, petalPaint);
    }

    // Inner seed dot
    canvas.drawCircle(center, radius * 0.17, Paint()..color = accent);
  }

  @override
  bool shouldRepaint(covariant _MandalaPainter oldDelegate) {
    return oldDelegate.primary != primary || oldDelegate.accent != accent;
  }
}
