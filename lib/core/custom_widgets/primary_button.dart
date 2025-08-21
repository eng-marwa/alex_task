import 'package:alex_task/core/resources/app_button_style.dart';
import 'package:alex_task/core/resources/app_text_styles.dart';
import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.onPressed, required this.text});

  final VoidCallback onPressed;
  final String text;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: AppButtonStyle.primaryButtonStyle,
      onPressed: onPressed,
      child: Text(text, style: AppTextStyles.whiteColorSemiBold20),
    );
  }
}
