import 'package:flutter/material.dart';

class Buttons extends StatelessWidget {
  final String buttonName;
  VoidCallback onPressed;

  Buttons({
    super.key, 
    required this.buttonName, 
    required this.onPressed
    });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      color: const Color.fromARGB(255, 184, 119, 124),
      child: Text(buttonName),
    );
  }
}