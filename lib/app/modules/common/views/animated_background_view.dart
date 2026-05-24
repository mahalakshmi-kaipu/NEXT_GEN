import 'package:flutter/material.dart';
import 'background_painter.dart';

class AnimatedBackgroundView extends StatefulWidget {
  final Widget child;
  const AnimatedBackgroundView({Key? key, required this.child})
      : super(key: key);

  @override
  State<AnimatedBackgroundView> createState() => _AnimatedBackgroundViewState();
}

class _AnimatedBackgroundViewState extends State<AnimatedBackgroundView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (_, __) {
              return CustomPaint(
                painter: BackgroundPainter(_controller.value),
              );
            },
          ),
        ),
        widget.child,
      ],
    );
  }
}
