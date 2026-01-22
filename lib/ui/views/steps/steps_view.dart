import 'package:flutter/material.dart';
import 'package:onboarding_screen/ui/common/app_colors.dart';
import 'package:onboarding_screen/ui/common/appbar.dart';
import 'package:onboarding_screen/ui/views/steps/widgets/application_view.dart';
import 'package:onboarding_screen/ui/views/steps/widgets/customer_view.dart';
import 'package:onboarding_screen/ui/views/steps/widgets/download_view.dart';
import 'package:onboarding_screen/ui/views/steps/widgets/summary_view.dart';
import 'package:stacked/stacked.dart';

import 'steps_viewmodel.dart';

class StepsView extends StackedView<StepsViewModel> {
  const StepsView({Key? key}) : super(key: key);

  @override
  void onViewModelReady(StepsViewModel viewModel) {
    viewModel.pageController.addListener(() {
      int page = viewModel.pageController.page?.round() ?? 0;
      if (viewModel.currentIndex != page) viewModel.setIndex(page);
    });
    super.onViewModelReady(viewModel);
  }

  @override
  Widget builder(
    BuildContext context,
    StepsViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      appBar: buildAppBar(title: 'Details'),
      body: Container(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(
                height: 23,
              ),
              buildStepIndicator(viewModel),
              
              Expanded(
                  child: PageView.builder(
                      controller: viewModel.pageController,
                      itemCount: viewModel.totalSteps,
                      physics: const ScrollPhysics(),
                      itemBuilder: (context, index) {
                        final steps = [
                          SummaryView(
                            viewModel: viewModel,
                          ),
                          const ApplicationView(),
                          const CustomerView(),
                          const DownloadView(),
                        ];
                        return steps[index];
                      }))
            ],
          ),
        ),
      ),
    );
  }

  Widget buildStepIndicator(StepsViewModel model) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(model.totalSteps, (index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: 60,
          height: 8,
          decoration: BoxDecoration(
              color: model.completedSteps.contains(index)
                  ? kcPrimaryColor
                  : kcGrey2Color,
              borderRadius: BorderRadius.circular(4)),
        );
      }),
    );
  }

  @override
  StepsViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      StepsViewModel();
}
