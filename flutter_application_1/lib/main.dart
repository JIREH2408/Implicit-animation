import 'package:flutter/material.dart';
import 'dart:math' show pi;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animaciones Combinadas 2',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const AnimatedContainerDemo(),
    );
  }
}

class AnimatedContainerDemo extends StatefulWidget {
  const AnimatedContainerDemo({Key? key}) : super(key: key);

  @override
  State<AnimatedContainerDemo> createState() => _AnimatedContainerDemoState();
}

class _AnimatedContainerDemoState extends State<AnimatedContainerDemo> {
  double _width = 130;
  double _height = 130;
  double _borderRadius = 25.0;
  double _opacity = 1.0;
  double _rotation = 0.0;
  Color _startColor = Colors.teal;
  Color _endColor = Colors.lightGreenAccent;
  Alignment _alignment = Alignment.center;
  bool _isCircle = true;

  void _animateContainer() {
    setState(() {
      _width = _width == 130 ? 230 : 130;
      _height = _height == 130 ? 230 : 130;
      _borderRadius = _borderRadius == 25 ? 100 : 25;
      _opacity = _opacity == 1.0 ? 0.5 : 1.0;
      _rotation = _rotation == 0.0 ? -pi / 5 : 0.0;
      _startColor = _startColor == Colors.teal ? Colors.indigoAccent : Colors.teal;
      _endColor = _endColor == Colors.lightGreenAccent ? Colors.amberAccent : Colors.lightGreenAccent;
      _alignment = _alignment == Alignment.center ? Alignment.topLeft : Alignment.center;
      _isCircle = !_isCircle;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        title: const Text('Animaciones Dinámicas'),
        backgroundColor: Colors.teal,
        elevation: 6,
        centerTitle: true,
        foregroundColor: Colors.white,
      ),
      body: AnimatedAlign(
        alignment: _alignment,
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeInOutBack,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedRotation(
              turns: _rotation / (2 * pi),
              duration: const Duration(milliseconds: 800),
              curve: Curves.elasticOut,
              child: AnimatedContainer(
                width: _width,
                height: _height,
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeInOutCubic,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [_startColor, _endColor],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                  ),
                  borderRadius: BorderRadius.circular(_borderRadius),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Center(
                  child: AnimatedOpacity(
                    opacity: _opacity,
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      transitionBuilder: (child, animation) => RotationTransition(
                        turns: animation,
                        child: child,
                      ),
                      child: Icon(
                        _isCircle ? Icons.circle : Icons.square,
                        key: ValueKey(_isCircle),
                        color: Colors.white,
                        size: 65,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 45),
            ElevatedButton.icon(
              onPressed: _animateContainer,
              icon: const Icon(Icons.play_circle_fill),
              label: const Text('Transformar'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                backgroundColor: Colors.indigoAccent,
                foregroundColor: Colors.white,
                elevation: 8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
