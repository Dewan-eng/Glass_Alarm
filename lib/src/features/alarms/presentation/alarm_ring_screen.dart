import 'package:flutter/material.dart';
import 'dart:math' as math;

class AlarmRingScreen extends StatefulWidget {
  final String label;
  final VoidCallback onDismiss;

  const AlarmRingScreen({
    super.key,
    required this.label,
    required this.onDismiss,
  });

  @override
  State<AlarmRingScreen> createState() => _AlarmRingScreenState();
}

class _AlarmRingScreenState extends State<AlarmRingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // This creates the "Heartbeat" pulsing effect
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1. The Pulsing Background
          Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Container(
                  width: 300 + (_controller.value * 100),
                  height: 300 + (_controller.value * 100),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.redAccent
                        .withOpacity(0.5 - (_controller.value * 0.5)),
                  ),
                );
              },
            ),
          ),

          // 2. The Alarm Content
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.alarm, size: 80, color: Colors.white),
              const SizedBox(height: 20),
              Text(
                widget.label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.w200,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "ALARM",
                style: TextStyle(
                  color: Colors.redAccent,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 5,
                ),
              ),
            ],
          ),

          // 3. The Slide-to-Stop Button (Bottom)
          Positioned(
            bottom: 60,
            left: 30,
            right: 30,
            child: SlideToStopSlider(onSlideCompleted: widget.onDismiss),
          ),
        ],
      ),
    );
  }
}

// --- Custom Slider Widget (No extra packages needed!) ---
class SlideToStopSlider extends StatefulWidget {
  final VoidCallback onSlideCompleted;
  const SlideToStopSlider({super.key, required this.onSlideCompleted});

  @override
  State<SlideToStopSlider> createState() => _SlideToStopSliderState();
}

class _SlideToStopSliderState extends State<SlideToStopSlider> {
  double _dragValue = 0.0;
  final double _maxWidth = 300.0; // Approximate width of the slider track

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: Colors.grey[900], // Changed from transparent to Solid Dark Grey
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: Colors.white12), // Subtle border
      ),
      child: Stack(
        children: [
          // Text Instructions
          const Center(
            child: Text(
              "Slide to Stop  >>>",
              style: TextStyle(
                  color: Colors.white54, // Explicit readable color
                  fontSize: 18,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w600),
            ),
          ),

          // The Draggable Circle
          LayoutBuilder(
            builder: (context, constraints) {
              final maxDrag = constraints.maxWidth - 70;

              return Positioned(
                left: _dragValue,
                child: GestureDetector(
                  onHorizontalDragUpdate: (details) {
                    setState(() {
                      _dragValue += details.delta.dx;
                      _dragValue = _dragValue.clamp(0.0, maxDrag);
                    });
                  },
                  onHorizontalDragEnd: (details) {
                    if (_dragValue > maxDrag * 0.8) {
                      widget.onSlideCompleted();
                    } else {
                      setState(() {
                        _dragValue = 0.0;
                      });
                    }
                  },
                  child: Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Colors.redAccent, // Bright Red button
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.red.withOpacity(0.3),
                          blurRadius: 10,
                          spreadRadius: 2,
                        )
                      ],
                    ),
                    child: const Icon(Icons.chevron_right,
                        color: Colors.white, size: 32),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
