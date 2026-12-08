import 'package:flutter/material.dart';
import 'package:number_generator/themes/app_colors.dart';


class GuessButtons extends StatelessWidget {
  final VoidCallback onHigher;
  final VoidCallback onLower;

  const GuessButtons({
    super.key,
    required this.onHigher,
    required this.onLower,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _GuessButton(
            label: 'Lower',
            color: AppColors.surface,
            onPressed: onLower,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _GuessButton(
            label: 'Higher',
            color: AppColors.accent,
            onPressed: onHigher,
          ),
        ),
      ],
    );
  }
}

class _GuessButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onPressed;

  const _GuessButton({
    required this.label,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: AppColors.ink,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: AppColors.ink, width: 2.5),
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}