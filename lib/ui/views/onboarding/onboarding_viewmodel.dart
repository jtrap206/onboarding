import 'package:flutter/material.dart';
import 'package:onboarding_screen/models/onboarding_item.dart';
import 'package:stacked/stacked.dart';

class OnboardingViewModel extends BaseViewModel {
  var onboardingList = [
    OnboardingItems(
        title: 'This is, The\nBegining',
        svgPath: 'assets/images/onboarding1.svg',
        subtitle:
            'The future belongs to those who believe in \nthe beauty of their dreams'),
    OnboardingItems(
        title: 'The future, is\nIn your hands',
        svgPath: 'assets/images/onboarding2.svg',
        subtitle: 'Nothing is impossible,\nthe word itself says Im possible!'),
    OnboardingItems(
        title: 'BOY, Just\nDo it',
        svgPath: 'assets/images/onboarding3.svg',
        subtitle: 'Nothing is impossible,\nthe word itself says Im possible!')
  ];

  int currentIndex = 0;
  PageController pageController =
      PageController(initialPage: 0, keepPage: true, viewportFraction: 1.0);

  setIndex(int index) {
    currentIndex = index;
    notifyListeners();
  }
}
