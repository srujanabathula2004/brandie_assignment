import 'package:flutter/material.dart';
import '../core/dimensions.dart';
import '../core/typography.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool enabled;

  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: enabled ? onPressed : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: enabled
            ? Theme.of(context).colorScheme.primary
            : Colors.grey.shade300,
        foregroundColor: Colors.white,
        disabledBackgroundColor: Colors.grey.shade300,
        disabledForegroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.xxl,
          vertical: AppDimensions.md,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        ),
        elevation: 0,
      ),
      child: Text(
        label,
        style: AppTypography.labelLarge.copyWith(
          color: enabled ? Colors.white : Colors.white70,
        ),
      ),
    );
  }
}
