import 'package:flutter/material.dart';

class RaisedButton extends StatelessWidget {
  final Color color;
  final VoidCallback onPressed;
  final Widget? child;
  final OutlinedBorder shape;

  const RaisedButton(
      {super.key, required this.color, required this.onPressed, this.child, required this.shape});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: shape,
        ),
        onPressed: onPressed,
        child: child);
  }
}
