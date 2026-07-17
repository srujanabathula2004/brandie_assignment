import 'package:flutter/material.dart';
import 'package:brandie_assignment/core/colors.dart';
import 'package:brandie_assignment/core/constants.dart';
import 'package:brandie_assignment/core/dimensions.dart';
import 'package:brandie_assignment/core/typography.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';

class EditCaptionScreen extends StatefulWidget {
  final String initialCaption;

  const EditCaptionScreen({super.key, required this.initialCaption});

  @override
  State<EditCaptionScreen> createState() => _EditCaptionScreenState();
}

class _EditCaptionScreenState extends State<EditCaptionScreen> {
  late final TextEditingController _controller;
  bool _hasChanged = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialCaption);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTextChanged(String value) {
    final changed = value != widget.initialCaption;
    if (changed != _hasChanged) {
      setState(() {
        _hasChanged = changed;
      });
    }
  }

  void _onSave() {
    if (_hasChanged) {
      Navigator.pop(context, 'saved');
    }
  }

  @override
  Widget build(BuildContext context) {
    final remaining = AppConstants.maxCaptionLength - _controller.text.length;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          AppConstants.editCaptionTitle,
          style: AppTypography.titleMedium,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(
              right: AppDimensions.lg,
              top: AppDimensions.sm,
              bottom: AppDimensions.sm,
            ),
            child: PrimaryButton(
              label: AppConstants.save,
              enabled: _hasChanged,
              onPressed: _onSave,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppDimensions.lg),
        child: Column(
          children: [
            Expanded(
              child: CustomTextField(
                controller: _controller,
                maxLength: AppConstants.maxCaptionLength,
                onChanged: _onTextChanged,
              ),
            ),
            const SizedBox(height: AppDimensions.sm),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                '$remaining characters remaining',
                style: AppTypography.caption.copyWith(
                  color: remaining < 50 ? Colors.red : AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
