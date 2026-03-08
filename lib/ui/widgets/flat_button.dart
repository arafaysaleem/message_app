import 'package:flutter/material.dart';

class FlatButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onPressed;
  final Color? color;
  final Color? splashColor;
  final Color? highlightColor;
  final ShapeBorder? shape;

  const FlatButton({super.key, required this.child, required this.onPressed, this.color, this.splashColor, this.shape, this.highlightColor});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      highlightColor: highlightColor,
      splashColor: splashColor,
      onTap: onPressed,
      child: Card(
        color: color != null ? color : theme.colorScheme.primaryContainer,
        shape: shape,
        /*padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: border
        ),*/
        child: child,
      ),
    );
  }
}
