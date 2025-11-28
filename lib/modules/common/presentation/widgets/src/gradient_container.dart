import 'package:flutter/material.dart';

class GradientContainer extends StatelessWidget {
  const GradientContainer({super.key, required this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      // height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [
    Color(0xFF1F0A34),    // exact top-left color from your screenshot
    Color(0xFF0F071F),
    Color(0xFF000000),
  ],
  stops: [0.0, 0.65, 1.0],
        ),
      ),
      child: child,
    );
  }
}
