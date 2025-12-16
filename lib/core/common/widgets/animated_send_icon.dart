import 'dart:math' show pi;

import 'package:flutter/material.dart';

class AnimatedSendIcon extends StatefulWidget {
  const AnimatedSendIcon({
    super.key,
  });

  @override
  State<AnimatedSendIcon> createState() => _AnimatedSendIconState();
}

class _AnimatedSendIconState extends State<AnimatedSendIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration:
          const Duration(seconds: 4), // Controls the speed of the animation
    )..repeat(); // Repeats the animation infinitely.
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      width: 50,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return ShaderMask(
            shaderCallback: (rect) {
              return SweepGradient(
                startAngle: 0.0,
                endAngle: 2 * pi, // Full circle
                colors: const [
                  Colors.red,
                  Colors.yellow,
                  Color.fromARGB(255, 255, 155, 148),
                  Colors
                      .blue, // Adding the first color again for smooth looping
                  Color.fromARGB(255, 253, 20, 4),
                ],

                transform: GradientRotation(_controller.value * 2 * pi),
              ).createShader(rect);
            },
            child: const Icon(
              Icons.send_rounded,
              color: Colors.white, // Base icon color
            ),
          );
        },
      ),
    );
  }
}
