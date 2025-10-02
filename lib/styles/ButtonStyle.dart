import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'colorsStyle.dart';

class Button extends StatelessWidget {

  final VoidCallback onPressed;
  final Widget child;

  const Button({
    super.key,
    required this.onPressed,
    required this.child
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          maximumSize: Size.fromHeight(50),
          minimumSize: Size.fromHeight(50),
          elevation: 0,
          backgroundColor: buttonColor,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: child
    );
  }
}
