import 'dart:math';
import 'package:flutter/material.dart';

// Task 5: AnimatedContainer that changes color, size, and border radius when tapped
class AnimatedContainerBox extends StatefulWidget {
  const AnimatedContainerBox({Key? key}) : super(key: key);

  @override
  State<AnimatedContainerBox> createState() => _AnimatedContainerBoxState();
}

class _AnimatedContainerBoxState extends State<AnimatedContainerBox> {
  Color _color = Colors.pink;
  double _width = 120;
  double _height = 120;
  double _radius = 16;
  final Random _random = Random();

  void _randomize() {
    setState(() {
      _color = Color.fromARGB(
        255,
        _random.nextInt(256),
        _random.nextInt(256),
        _random.nextInt(256),
      );
      _width = 80 + _random.nextDouble() * 140;
      _height = 80 + _random.nextDouble() * 140;
      _radius = _random.nextDouble() * 64;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _randomize,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        width: _width,
        height: _height,
        decoration: BoxDecoration(
          color: _color,
          borderRadius: BorderRadius.circular(_radius),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 8)],
        ),
        child: const Center(child: Text('Tap me', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
      ),
    );
  }
}
