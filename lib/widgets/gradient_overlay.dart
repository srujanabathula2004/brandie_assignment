import 'package:flutter/material.dart';

class GradientOverlay extends StatelessWidget {
  final Widget? child;

  const GradientOverlay({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [Colors.black87, Colors.black54, Colors.transparent],
          stops: [0.0, 0.4, 1.0],
        ),
      ),
      child: child,
    );
  }
}
