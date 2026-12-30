import 'package:flutter/material.dart';

import 'custom_text.dart';

/// A reusable button widget that renders a [CustomText] label and invokes
/// the provided [onPressed] callback when tapped.
class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.fontSize = 20,
    this.textColor = Colors.white,
    this.backgroundColor,
  });

  final String label;
  final VoidCallback onPressed;
  final double fontSize;
  final Color textColor;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor:
            backgroundColor ?? Colors.white.withValues(alpha: 0.15),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: CustomText(label, fontSize: fontSize, color: textColor),
    );
  }
}
