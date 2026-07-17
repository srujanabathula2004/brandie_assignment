import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../core/dimensions.dart';
import '../core/typography.dart';
import '../models/loading_step.dart';

class ProgressStep extends StatelessWidget {
  final LoadingStep step;
  final bool isCurrent;

  const ProgressStep({super.key, required this.step, this.isCurrent = false});

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: AppDimensions.animationNormal,
      opacity: step.completed || isCurrent ? 1.0 : 0.4,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppDimensions.sm),
        child: Row(
          children: [
            _buildIndicator(),
            const SizedBox(width: AppDimensions.lg),
            Expanded(
              child: Text(
                step.title,
                style: AppTypography.bodyLarge.copyWith(
                  color: step.completed
                      ? AppColors.primary
                      : AppColors.textPrimary,
                  fontWeight: isCurrent ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
            if (step.completed)
              const Icon(
                Icons.check_circle,
                color: AppColors.primary,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildIndicator() {
    if (step.completed) {
      return Container(
        width: 20,
        height: 20,
        decoration: const BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.check, color: Colors.white, size: 14),
      );
    }
    if (isCurrent) {
      return SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          color: AppColors.primary,
        ),
      );
    }
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        shape: BoxShape.circle,
      ),
    );
  }
}
