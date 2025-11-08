import 'package:flutter/material.dart';

// Task 2: CustomTitle - a reusable stateless widget that shows bold text size 24
class CustomTitle extends StatelessWidget {
  final String text;
  final Color color;
  const CustomTitle({Key? key, required this.text, required this.color}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: color,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
