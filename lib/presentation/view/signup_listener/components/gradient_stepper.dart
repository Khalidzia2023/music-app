import 'package:flutter/material.dart';


class GradientDotStepper extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final Function(int) onTap;

  const GradientDotStepper({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(totalSteps * 2 - 1, (index) {
        // DOTS BETWEEN STEPS
        if (index.isOdd) {
          int leftStep = (index ~/ 2) + 1;
          bool isActiveDot = leftStep < currentStep; // FIXED LOGIC

          return Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(12, (i) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Container(
                    width: 4,
                    height: 4,
                    decoration: BoxDecoration(
                      color: isActiveDot
                          ? Colors.orange.withOpacity(0.7)
                          : Colors.grey.shade600,
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              }),
            ),
          );
        }


        int stepNumber = (index ~/ 2) + 1;

        bool isActive = stepNumber == currentStep;
        bool isCompleted = stepNumber < currentStep; // NEW


        return GestureDetector(
          onTap: () => onTap(stepNumber),
          child: Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: (isActive || isCompleted)     // IMPORTANT
                  ? const LinearGradient(
                colors: [
                  Color(0xFFFFB36B),
                  Color(0xFFFF6A00),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
                  : null,
              border: (!isActive && !isCompleted)
                  ? Border.all(color: Colors.grey.shade500, width: 2)
                  : null,
              color: (isActive || isCompleted) ? null : Colors.black,
            ),
            child: Center(
              child: Text(
                "$stepNumber",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );

      }),
    );
  }
}