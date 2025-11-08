// Main entry for the lab application. Implements Task 8 (theming) and Task 4/10 (HomePage combining widgets).
import 'package:flutter/material.dart';
import 'widgets/custom_title.dart';
import 'widgets/custom_counter.dart';
import 'widgets/animated_container_box.dart';
import 'widgets/animated_logo.dart';
import 'widgets/gesture_demo.dart';
import 'widgets/animated_list_demo.dart';

void main() {
  runApp(const LabApp());
}

class LabApp extends StatefulWidget {
  const LabApp({Key? key}) : super(key: key);

  @override
  State<LabApp> createState() => _LabAppState();
}

class _LabAppState extends State<LabApp> {
  // ThemeMode state for Task 8
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme(bool isDark) {
    setState(() => _themeMode = isDark ? ThemeMode.dark : ThemeMode.light);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mobile Programming Lab 9',
      themeMode: _themeMode,
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: Colors.grey[900],
      ),
      home: HomePage(onThemeChanged: _toggleTheme, isDark: _themeMode == ThemeMode.dark),
    );
  }
}

class HomePage extends StatefulWidget {
  final ValueChanged<bool> onThemeChanged;
  final bool isDark;
  const HomePage({Key? key, required this.onThemeChanged, required this.isDark}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 9 — Advanced UI & Animations'),
        actions: [
          // Theme toggle in app bar (Task 8)
          Row(
            children: [
              const Icon(Icons.light_mode),
              Switch(
                value: widget.isDark,
                onChanged: (v) => widget.onThemeChanged(v),
              ),
              const Icon(Icons.dark_mode),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Task 2: CustomTitle
              const CustomTitle(text: 'Welcome to Lab 9', color: Colors.indigo),
              const SizedBox(height: 12),

              // Task 1: simple boxes using Container, Row, Column, Wrap
              const CustomTitle(text: 'Task 1 — Widgets Layout', color: Colors.teal),
              const SizedBox(height: 8),
              _buildBoxesLayout(),
              const SizedBox(height: 16),

              // Task 3 & 4: CustomCounter and heading
              const CustomTitle(text: 'Task 4 — Counter', color: Colors.orange),
              const SizedBox(height: 8),
              const CustomCounter(),
              const SizedBox(height: 16),

              // Task 5: AnimatedContainer
              const CustomTitle(text: 'Task 5 — AnimatedContainer', color: Colors.purple),
              const SizedBox(height: 8),
              const AnimatedContainerBox(),
              const SizedBox(height: 16),

              // Task 6: Explicit animation
              const CustomTitle(text: 'Task 6 — Explicit Animation', color: Colors.blue),
              const SizedBox(height: 8),
              const AnimatedLogoWidget(),
              const SizedBox(height: 16),

              // Task 7: GestureDetector demo
              const CustomTitle(text: 'Task 7 — GestureDetector', color: Colors.green),
              const SizedBox(height: 8),
              const GestureDemo(),
              const SizedBox(height: 16),

              // Task 9: AnimatedList
              const CustomTitle(text: 'Task 9 — AnimatedList', color: Colors.brown),
              const SizedBox(height: 8),
              const AnimatedListDemo(),

              const SizedBox(height: 24),
              const CustomTitle(text: 'Task 10 — Combined UI (You did it!)', color: Colors.indigo),
              const SizedBox(height: 8),
              const Text('This page combines the custom widgets, animations, gestures, and theme toggle.'),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  // Task 1: Demonstration layout using Container, Row, Column, Wrap
  Widget _buildBoxesLayout() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _coloredBox(Colors.red, 'A'),
              _coloredBox(Colors.blue, 'B'),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _coloredBox(Colors.green, 'C', size: 80),
              _coloredBox(Colors.orange, 'D', size: 80),
              _coloredBox(Colors.purple, 'E', size: 80),
            ],
          ),
        ],
      ),
    );
  }

  Widget _coloredBox(Color color, String label, {double size = 60}) {
    return Container(
      width: size,
      height: size,
      margin: const EdgeInsets.all(6),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4)],
      ),
      child: Center(
        child: Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
