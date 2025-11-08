import 'package:flutter/material.dart';

// Task 3: CustomCounter - stateful counter widget with increment and decrement
class CustomCounter extends StatefulWidget {
  const CustomCounter({Key? key}) : super(key: key);

  @override
  State<CustomCounter> createState() => _CustomCounterState();
}

class _CustomCounterState extends State<CustomCounter> {
  int _count = 0;

  void _increment() => setState(() => _count++);
  void _decrement() => setState(() => _count--);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(onPressed: _decrement, icon: const Icon(Icons.remove)),
            Text('$_count', style: Theme.of(context).textTheme.headline6),
            IconButton(onPressed: _increment, icon: const Icon(Icons.add)),
          ],
        ),
      ),
    );
  }
}
