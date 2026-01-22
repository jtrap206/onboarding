import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:onboarding_screen/app/app.locator.dart';
import 'package:onboarding_screen/services/global_service.dart';
import 'package:onboarding_screen/ui/common/app_colors.dart';
import 'package:onboarding_screen/ui/common/app_strings.dart';
import 'package:onboarding_screen/ui/views/home/home_view.dart';
import 'package:onboarding_screen/ui/views/onboarding/onboarding_view.dart';
import 'package:onboarding_screen/ui/views/steps/steps_view.dart';

import '../../../../models/page_item.dart';

List<PageItem> tabPages({
  required BuildContext context,
  required Function onPageChange,
}) =>
    [
      PageItem(
          page: const StepsView(),
          bottomNavigationBarItem: customBottomNavigationBarItem(
            assetPath: AppAssets.homeSvg,
            label: 'Home',
            currentIndex: 0,
          )),
      PageItem(
          page: const OnboardingView(),
          bottomNavigationBarItem: customBottomNavigationBarItem(
            assetPath: AppAssets.historySvg,
            label: 'History',
            currentIndex: 1,
          )),
      PageItem(
          page: const HomeView(),
          bottomNavigationBarItem: customBottomNavigationBarItem(
            assetPath: AppAssets.profileSvg,
            label: 'Profile',
            currentIndex: 2,
          )),
    ];

BottomNavigationBarItem customBottomNavigationBarItem(
    {required String assetPath,
    required String label,
    required int currentIndex}) {
  final int selectedIndex = locator<GlobalService>().selectedHomeTabIndex;
  return BottomNavigationBarItem(
      activeIcon: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          SvgPicture.asset(
            assetPath,
            height: 24,
            width: 24,
            colorFilter:
                const ColorFilter.mode(kcBlueGreyColor, BlendMode.srcIn),
          ),
          const SizedBox(height: 4)
        ],
      ),
      icon: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          SvgPicture.asset(
            assetPath,
            height: 24,
            width: 24,
            colorFilter: ColorFilter.mode(
                currentIndex == selectedIndex
                    ? kcBlackColor
                    : kcUnselectedColor,
                BlendMode.srcIn),
          ),
          const SizedBox(height: 4),
        ],
      ),
      label: label);
}
