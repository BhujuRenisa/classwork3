
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class MyButtonWidgets extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const MyButtonWidgets({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Text(text),
      ),
    );
  }
}
