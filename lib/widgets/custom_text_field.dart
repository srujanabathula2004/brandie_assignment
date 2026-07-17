import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../core/typography.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final int maxLength;
  final ValueChanged<String>? onChanged;

  const CustomTextField({
    super.key,
    required this.controller,
    this.maxLength = 500,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            maxLines: null,
            expands: true,
            textAlignVertical: TextAlignVertical.top,
            onChanged: onChanged,
            style: AppTypography.bodyLarge,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: 'Write your caption here...',
              hintStyle: AppTypography.bodyLarge.copyWith(
                color: AppColors.textHint,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
