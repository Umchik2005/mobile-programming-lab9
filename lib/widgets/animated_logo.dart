import 'package:flutter/material.dart';

// Task 6: Explicit animation using AnimationController, Tween<double>, AnimatedBuilder
class AnimatedLogoWidget extends StatefulWidget {
  const AnimatedLogoWidget({Key? key}) : super(key: key);

  @override
  State<AnimatedLogoWidget> createState() => _AnimatedLogoWidgetState();
}

class _AnimatedLogoWidgetState extends State<AnimatedLogoWidget> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2));
    // Tween will drive a left-to-right movement as a fraction of the available width
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() => _running = false);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _start() {
    if (!_running) {
      setState(() => _running = true);
      _controller.reset();
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // AnimatedBuilder will rebuild to move the logo
        LayoutBuilder(
          builder: (context, constraints) {
            final double maxWidth = constraints.maxWidth - 80; // reserve logo width
            return SizedBox(
              height: 80,
              child: AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(_animation.value * maxWidth, 0),
                    child: child,
                  );
                },
                child: const FlutterLogo(size: 80),
              ),
            );
          },
        ),
        const SizedBox(height: 8),
        ElevatedButton(onPressed: _start, child: const Text('Start Animation')),
      ],
    );
  }
}
