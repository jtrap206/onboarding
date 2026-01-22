import 'package:flutter/material.dart';
import 'package:onboarding_screen/ui/common/app_colors.dart';
import 'package:onboarding_screen/ui/common/app_custom_button.dart';
import 'package:onboarding_screen/ui/common/app_styles.dart';
import 'package:onboarding_screen/ui/common/ui_helpers.dart';
import 'package:onboarding_screen/ui/views/onboarding/widgets/dot_builder.dart';
import 'package:stacked/stacked.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'onboarding_viewmodel.dart';

class OnboardingView extends StackedView<OnboardingViewModel> {
  const OnboardingView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    OnboardingViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: PageView.builder(
        itemBuilder: (context, int index) {
          return Container(
              color: Colors.white10,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      viewModel.onboardingList[index].title,
                      textAlign: TextAlign.center,
                      style: bodyText1.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    verticalSpaceLarge,
                    SvgPicture.asset(viewModel.onboardingList[index].svgPath),
                    verticalSpaceLarge,
                    Text(
                      viewModel.onboardingList[index].subtitle,
                      textAlign: TextAlign.center,
                      style: bodyText1.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: kcGreyColor,
                      ),
                    ),
                    verticalSpaceLarge,
                    DotIndicator(itemCount: viewModel.onboardingList.length)
                  ],
                ),
              ));
        },
        itemCount: viewModel.onboardingList.length,
        controller: viewModel.pageController,
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        pageSnapping: true,
        reverse: false,
        clipBehavior: Clip.hardEdge,
        onPageChanged: (index) {
          viewModel.setIndex(index);
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CustomButton(
              onTap: () {},
              label: 'Next',
            ),
            verticalSpaceSmall,
            CustomButton(
              onTap: () {},
              label: 'Skip',
              buttonColor: kcWhiteColor,
              labelColor: kcPrimaryColor,
            )
          ],
        ),
      ),
    );
  }

  @override
  OnboardingViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      OnboardingViewModel();
}
