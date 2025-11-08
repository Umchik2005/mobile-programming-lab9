import 'package:flutter/material.dart';

// Task 7: GestureDetector practice — single tap, double tap, long press
class GestureDemo extends StatefulWidget {
  const GestureDemo({Key? key}) : super(key: key);

  @override
  State<GestureDemo> createState() => _GestureDemoState();
}

class _GestureDemoState extends State<GestureDemo> {
  String _message = 'Try tapping me';
  Color _bg = Colors.tealAccent;

  void _onTap() => setState(() {
        _message = 'Single Tap detected';
        _bg = Colors.lightBlueAccent;
      });

  void _onDoubleTap() => setState(() {
        _message = 'Double Tap detected';
        _bg = Colors.deepPurpleAccent;
      });

  void _onLongPress() => setState(() {
        _message = 'Long Press detected';
        _bg = Colors.orangeAccent;
      });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _onTap,
      onDoubleTap: _onDoubleTap,
      onLongPress: _onLongPress,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _bg,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 6)],
        ),
        child: Row(
          children: [
            const Icon(Icons.touch_app, size: 36),
            const SizedBox(width: 12),
            Expanded(child: Text(_message, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600))),
          ],
        ),
      ),
    );
  }
}
