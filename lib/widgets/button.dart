import 'package:flutter/material.dart';

class StartButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const StartButton({super.key, required this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: ButtonStyle(
        overlayColor: WidgetStateProperty.all(
          Colors.transparent,
        ),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.pressed)) {
            return Colors.black;
          }
          return const Color.fromARGB(255, 240, 0, 0);
        }),
        textStyle: WidgetStateProperty.all(
          const TextStyle(
            fontSize: 80,
            fontFamily: 'impact',
          ),
        ),
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.pressed)) {
            return Colors.white;
          }
          return Colors.black;
        }),
        shape: WidgetStateProperty.all(
          const RoundedRectangleBorder(
            side: BorderSide(
              color: Color.fromARGB(0, 146, 0, 0),
              width: 4,
            ),
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          text,
        ),
      ),
    );
  }
}