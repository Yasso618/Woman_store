import 'package:flutter/material.dart';

class EyeBottom extends StatefulWidget {
  const EyeBottom({super.key, required this.onPressed});
  final Function(bool value) onPressed;
  @override
  State<EyeBottom> createState() => _EyeBottomState();
}

class _EyeBottomState extends State<EyeBottom> {
  bool obscureText = true;
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        setState(() {
          obscureText = !obscureText;
          widget.onPressed(obscureText);
        });
      },
      icon: obscureText
          ? Icon(Icons.visibility_off, color: Colors.black)
          : const Icon(Icons.remove_red_eye, color: Colors.black),
    );
  }
}