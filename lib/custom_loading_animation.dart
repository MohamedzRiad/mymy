import 'package:flutter/material.dart';
import 'dart:math' as math;

class CustomLoadingAnimation extends StatefulWidget {
  const CustomLoadingAnimation({super.key});

  @override
  CustomLoadingAnimationState createState() => CustomLoadingAnimationState();
}

class CustomLoadingAnimationState extends State<CustomLoadingAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4), // Total animation duration
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return SizedBox(
            width: 150,
            height: 150,
            child: CustomPaint(
              painter: _LoadingPainter(animation: _controller.value),
            ),
          );
        },
      ),
    );
  }
}

class _LoadingPainter extends CustomPainter {
  final double animation;

  _LoadingPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    // Animation phases
    final double wifiPhase = animation < 0.3 ? (animation / 0.3) : 1.0;
    final double transitionPhase = (animation > 0.3 && animation < 0.4) ? ((animation - 0.3) / 0.1) : (animation >= 0.4 ? 1.0 : 0.0);
    final double bluetoothPhase = (animation >= 0.4) ? ((animation - 0.4) / 0.6) : 0.0;

    // --- Wi-Fi Phase ---
    if (transitionPhase < 1.0) {
      paint.color = Colors.blue.withAlpha(((1.0 - transitionPhase) * 255).round());
      // Draw Wi-Fi bars
      for (int i = 0; i < 3; i++) {
        final double barAnimation = (wifiPhase > (i * 0.2)) ? (math.sin((wifiPhase - (i*0.2)) * math.pi) * 0.5 + 0.5) : 0.0;
        final double radius = (i + 1) * 20.0;
        final Rect rect = Rect.fromCircle(center: center, radius: radius);
        canvas.drawArc(rect, -math.pi * 0.75, math.pi * 0.5, false, paint..strokeWidth = 4 * barAnimation);
      }
    }

    // --- Bluetooth Phase ---
    if (transitionPhase > 0.0) {
      paint.color = const Color(0xFF00BFFF).withAlpha((transitionPhase * 255).round());
      paint.strokeWidth = 5.0;
      // Draw Bluetooth symbol
      final Path path = Path();
      path.moveTo(center.dx, center.dy - 30);
      path.lineTo(center.dx, center.dy + 30);
      path.moveTo(center.dx, center.dy + 30);
      path.lineTo(center.dx - 20, center.dy + 10);
      path.lineTo(center.dx + 20, center.dy - 10);
      path.lineTo(center.dx - 20, center.dy + 10);

      canvas.drawPath(path, paint);

      // Radiating pulse
      if (bluetoothPhase > 0) {
        final double pulseAnimation = (bluetoothPhase * 2) % 1.0;
        final pulsePaint = Paint()
          ..color = const Color(0xFF00BFFF).withAlpha(((1.0 - pulseAnimation) * 255).round())
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4.0 * (1.0 - pulseAnimation);
        canvas.drawCircle(center, 40 * pulseAnimation, pulsePaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
