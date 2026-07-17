import 'dart:async';
import 'package:flutter/material.dart';
import 'package:brandie_assignment/core/constants.dart';
import 'package:brandie_assignment/core/dimensions.dart';
import 'package:brandie_assignment/core/typography.dart';
import 'package:brandie_assignment/core/colors.dart';
import '../../widgets/primary_button.dart';

class LaunchInstagramScreen extends StatefulWidget {
  const LaunchInstagramScreen({super.key});

  @override
  State<LaunchInstagramScreen> createState() => _LaunchInstagramScreenState();
}

class _LaunchInstagramScreenState extends State<LaunchInstagramScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _progressController;
  late Animation<double> _progressAnimation;
  int _currentMessageIndex = 0;
  Timer? _messageTimer;
  bool _isComplete = false;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );
    _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _progressController, curve: Curves.easeInOut),
    );
    _progressController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _isComplete = true;
        });
      }
    });
    _startMessageRotation();
    _progressController.forward();
  }

  void _startMessageRotation() {
    _messageTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        _currentMessageIndex =
            (_currentMessageIndex + 1) % AppConstants.launchMessages.length;
      });
    });
  }

  @override
  void dispose() {
    _progressController.dispose();
    _messageTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withValues(alpha: 0.5),
      body: Stack(
        fit: StackFit.expand,
        children: [
          _BlurredBackground(),
          Center(
            child: AnimatedContainer(
              duration: AppDimensions.animationNormal,
              margin: const EdgeInsets.symmetric(
                horizontal: AppDimensions.xxxl,
              ),
              padding: const EdgeInsets.all(AppDimensions.xxxl),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.black.withValues(alpha: 0.15),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: _isComplete
                  ? _LaunchContent()
                  : _LoadingContent(
                      progressAnimation: _progressAnimation,
                      currentMessageIndex: _currentMessageIndex,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BlurredBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.green.shade100, Colors.green.shade50, Colors.white],
        ),
      ),
      child: Center(
        child: Icon(
          Icons.local_florist,
          size: 200,
          color: Colors.green.withValues(alpha: 0.1),
        ),
      ),
    );
  }
}

class _LoadingContent extends StatelessWidget {
  final Animation<double> progressAnimation;
  final int currentMessageIndex;

  const _LoadingContent({
    required this.progressAnimation,
    required this.currentMessageIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.check_circle_outline,
          size: 48,
          color: AppColors.primary,
        ),
        const SizedBox(height: AppDimensions.lg),
        Text(
          AppConstants.launchTitle,
          style: AppTypography.titleLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppDimensions.sm),
        Text(
          AppConstants.launchSubtitle,
          style: AppTypography.caption,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppDimensions.xxl),
        AnimatedSwitcher(
          duration: AppDimensions.animationFast,
          child: Text(
            AppConstants.launchMessages[currentMessageIndex],
            key: ValueKey(currentMessageIndex),
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ),
        const SizedBox(height: AppDimensions.md),
        AnimatedBuilder(
          animation: progressAnimation,
          builder: (context, child) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
              child: LinearProgressIndicator(
                value: progressAnimation.value,
                minHeight: 6,
                backgroundColor: AppColors.divider,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AppColors.primary,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _LaunchContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: const BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check, color: Colors.white, size: 36),
        ),
        const SizedBox(height: AppDimensions.lg),
        Text('All Done!', style: AppTypography.headlineMedium),
        const SizedBox(height: AppDimensions.sm),
        Text(
          'Your smart posts are ready to share',
          style: AppTypography.caption,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppDimensions.xxl),
        PrimaryButton(label: 'Launch Instagram', onPressed: () {}),
        const SizedBox(height: AppDimensions.md),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            'Go Back',
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}
