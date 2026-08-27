import 'package:flutter/material.dart';

class Animatedboxpage extends StatefulWidget {
  final Widget child;
  const Animatedboxpage({
    super.key,
    required this.child,
  });

  @override
  State<Animatedboxpage> createState() => _AnimatedboxpageState();
}

class _AnimatedboxpageState extends State<Animatedboxpage> {
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
        curve: Curves.bounceIn,
        duration: Duration(seconds: 1),
        child: widget.child);
  }
}
