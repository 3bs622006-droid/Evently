import 'package:evently_app/core/utils/app_style.dart';
import 'package:flutter/material.dart';

class OnboardingActionButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const OnboardingActionButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: AppStyles.semi14White,
        ),
      ),
    );
  }
}