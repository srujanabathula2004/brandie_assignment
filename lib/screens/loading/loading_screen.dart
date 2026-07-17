import 'dart:async';
import 'package:flutter/material.dart';
import 'package:brandie_assignment/core/constants.dart';
import 'package:brandie_assignment/core/dimensions.dart';
import 'package:brandie_assignment/core/typography.dart';
import 'package:brandie_assignment/models/loading_step.dart';
import 'package:brandie_assignment/screens/launch_instagram/launch_instagram_screen.dart';
import '../../widgets/loading_card.dart';
import '../../widgets/progress_step.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>
    with SingleTickerProviderStateMixin {
  int _currentStep = 0;
  late List<LoadingStep> _steps;
  Timer? _stepTimer;

  @override
  void initState() {
    super.initState();
    _steps = AppConstants.loadingStepTitles
        .map((title) => LoadingStep(title: title))
        .toList();
    _startProgress();
  }

  @override
  void dispose() {
    _stepTimer?.cancel();
    super.dispose();
  }

  void _startProgress() {
    _stepTimer = Timer.periodic(AppDimensions.loadingStepDuration, (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        if (_currentStep < _steps.length) {
          _steps[_currentStep] = _steps[_currentStep].copyWith(completed: true);
          _currentStep++;
        }
        if (_currentStep >= _steps.length) {
          timer.cancel();
          _navigateToLaunch();
        }
      });
    });
  }

  void _navigateToLaunch() {
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (context, route, arguments) =>
                const LaunchInstagramScreen(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
          ),
        );
      }
    });
  }

  double get _progress {
    if (_currentStep >= _steps.length) return 1.0;
    return _currentStep / _steps.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.xxxl),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  AppConstants.loadingTitle,
                  style: AppTypography.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppDimensions.xxxxLarge),
                LoadingCard(
                  title: _currentStep < _steps.length
                      ? _steps[_currentStep].title
                      : AppConstants.loadingStepTitles.last,
                  progress: _progress,
                ),
                const SizedBox(height: AppDimensions.xxxl),
                _StepsList(steps: _steps, currentStep: _currentStep),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StepsList extends StatelessWidget {
  final List<LoadingStep> steps;
  final int currentStep;

  const _StepsList({required this.steps, required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: steps.asMap().entries.map((entry) {
        final isCurrent = entry.key == currentStep;
        return ProgressStep(step: entry.value, isCurrent: isCurrent);
      }).toList(),
    );
  }
}
