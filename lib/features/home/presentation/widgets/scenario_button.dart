import 'package:flutter/material.dart';

class ScenarioButton extends StatelessWidget {
  const ScenarioButton({
    super.key,
    required this.title,
    required this.onPressed,
  });

  final String title;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        child: Text(title),
      ),
    );
  }
}
