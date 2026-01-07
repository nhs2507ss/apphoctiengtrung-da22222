// lib/UI/widgets/rounded_button.dart
import 'package:flutter/material.dart';

class RoundedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool filled;

  const RoundedButton({super.key, required this.text, required this.onPressed, this.filled = true});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        backgroundColor: filled ? Theme.of(context).primaryColor : Colors.transparent,
      ),
      onPressed: onPressed,
      child: Text(text, style: TextStyle(color: filled ? Colors.white : Theme.of(context).primaryColor)),
    );
  }
}
