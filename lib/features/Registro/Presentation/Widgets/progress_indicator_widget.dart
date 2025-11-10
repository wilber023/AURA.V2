// lib/features/Registro/Presentation/Widgets/progress_indicator_widget.dart
import 'package:flutter/material.dart';
class ProgressIndicatorWidget extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const ProgressIndicatorWidget({
    super.key,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Paso $currentStep de $totalSteps',
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            totalSteps,
            (index) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: 60,
              height: 4,
              decoration: BoxDecoration(
                color: index < currentStep
                    ? const Color(0xFF6C63FF)
                    : Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
