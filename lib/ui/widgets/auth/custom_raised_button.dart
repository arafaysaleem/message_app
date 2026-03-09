import 'package:flutter/material.dart';

import '../raised_button.dart';

class CustomRaisedButton extends StatelessWidget {
  final text;
  final buttonColor;
  final VoidCallback onPressed;
  final double height;
  final double? width; //made the nullable to avoid constraining the width, on some screens, the text within the button overflowed
  final Widget? child;

  const CustomRaisedButton({
    super.key,
    required this.text,
    required this.buttonColor,
    required this.onPressed,
    required this.height,
    this.width,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: RaisedButton(
        onPressed: onPressed,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        color: buttonColor,
        child: child ?? Text(
          text,
          style: TextStyle(
            fontFamily: "Poppins",
            fontSize: 12,// autofill text was breaking to the next line, made it smaller so it'll fit within it's box
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
