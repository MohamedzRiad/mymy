import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key});

  @override
  TrackingScreenState createState() => TrackingScreenState();
}

class TrackingScreenState extends State<TrackingScreen> with TickerProviderStateMixin {
  double _signalStrength = 0.5;
  late AnimationController _controller;
  late AudioPlayer _audioPlayer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _audioPlayer = AudioPlayer();
  }

  @override
  void dispose() {
    _controller.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  void _playSound() async {
    await _audioPlayer.play(AssetSource('sounds/check.mp3'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tracking'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Center(
              child: CustomPaint(
                painter: ConcentricCirclesPainter(
                  signalStrength: _signalStrength,
                  animation: _controller,
                ),
                child: const SizedBox(
                  width: 300,
                  height: 300,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Slider(
              value: _signalStrength,
              onChanged: (value) {
                setState(() {
                  _signalStrength = value;
                  if (_signalStrength > 0.9) {
                    _controller.forward();
                    _playSound();
                  } else {
                    _controller.reverse();
                  }
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ConcentricCirclesPainter extends CustomPainter {
  final double signalStrength;
  final Animation<double> animation;

  ConcentricCirclesPainter({required this.signalStrength, required this.animation}) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.width / 2;
    final radius = maxRadius * (1 - signalStrength);

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    if (signalStrength > 0.9) {
      paint.color = Colors.green.withAlpha((animation.value * 255).round());
      const icon = Icons.check_circle;
      final textPainter = TextPainter(
        text: TextSpan(
          text: String.fromCharCode(icon.codePoint),
          style: TextStyle(
            fontSize: 100 * animation.value,
            fontFamily: icon.fontFamily,
            color: Colors.green.withAlpha((animation.value * 255).round()),
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(canvas, center - Offset(textPainter.width / 2, textPainter.height / 2));
    } else {
      paint.color = Colors.grey;
    }

    for (int i = 0; i < 3; i++) {
      canvas.drawCircle(center, radius * ((i + 1) / 3), paint);
    }
  }

  @override
  bool shouldRepaint(ConcentricCirclesPainter oldDelegate) {
    return oldDelegate.signalStrength != signalStrength || oldDelegate.animation.value != animation.value;
  }
}
