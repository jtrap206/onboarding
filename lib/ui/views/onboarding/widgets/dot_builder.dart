import 'package:flutter/material.dart';
import 'package:onboarding_screen/ui/common/app_colors.dart';
import 'package:onboarding_screen/ui/views/onboarding/onboarding_viewmodel.dart';
import 'package:stacked/stacked.dart';

class DotIndicator extends ViewModelWidget<OnboardingViewModel> {
  final int itemCount;

  const DotIndicator({super.key, required this.itemCount});

  @override
  Widget build(BuildContext context, OnboardingViewModel viewModel) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: List.generate(itemCount, (index) {
          bool isActive = index == viewModel.currentIndex;
          return AnimatedContainer(
            duration: const Duration(microseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            height: 8,
            width: isActive ? 32 : 8,
            decoration: BoxDecoration(
                color: isActive ? kcPrimaryColor : kcGrey1Color,
                borderRadius: BorderRadius.circular(16)),
          );
        }));
  }
}
