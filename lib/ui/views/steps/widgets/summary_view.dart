import 'package:flutter/material.dart';
import 'package:onboarding_screen/ui/common/app_colors.dart';
import 'package:onboarding_screen/ui/common/app_styles.dart';
import 'package:onboarding_screen/ui/common/app_text_field.dart';
import 'package:onboarding_screen/ui/common/app_utils.dart';
import 'package:onboarding_screen/ui/common/ui_helpers.dart';
import 'package:onboarding_screen/ui/views/steps/steps_viewmodel.dart';
import 'package:onboarding_screen/ui/views/steps/widgets/checkbox_widget.dart';

class SummaryView extends StatelessWidget {
  const SummaryView({super.key, required this.viewModel});

  final StepsViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Form(
      key: viewModel.summaryViewFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          verticalSpaceMedium,
          Text(
            'Summary',
            style: bodyText1.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          verticalSpaceSmall,
          Text(
            'Nature of Incident',
            style: bodyText1.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: kcTextColor,
            ),
          ),
          //expansion list tile
          verticalSpaceTiny,
          ListView.separated(
              separatorBuilder: (context, index) {
                return const Divider();
              },
              shrinkWrap: true,
              itemCount: viewModel.incidentType.entries.length,
              itemBuilder: (context, index) {
                final entriesList = viewModel.incidentType.entries.toList();
                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: VictimCheckbox(
                    title: entriesList[index].key,
                    isChecked: entriesList[index].value,
                    onChanged: (value) => viewModel.setIncidentType(index),
                  ),
                );
              }),
          // Column(
          //   crossAxisAlignment: CrossAxisAlignment.start,
          //   children: [
          //     ...viewModel.incidentType.entries.map((entry) {
          //       final index =
          //           viewModel.incidentType.keys.toList().indexOf(entry.key);
          //       return Padding(
          //         padding: const EdgeInsets.only(top: 8),
          //         child: VictimCheckbox(
          //           title: entry.key,
          //           isChecked: entry.value,
          //           onChanged: (value) => viewModel.setIncidentType(index),
          //         ),
          //       );
          //     }).toList()
          //   ],
          // ),
          verticalSpaceSmall,
          Text(
            'Description',
            style: bodyText1.copyWith(
                fontSize: 14, fontWeight: FontWeight.w500, color: kcTextColor),
          ),
          verticalSpaceTiny,
          BoxInputField(
            controller: viewModel.descController,
            withBorder: true,
            maxLines: 5,
            placeholder: 'Enter desc',
          ),
          verticalSpaceSmall,
          Text(
            'Select Date',
            style: bodyText1.copyWith(
                fontSize: 14, fontWeight: FontWeight.w500, color: kcTextColor),
          ),
          verticalSpaceTiny,
          BoxInputField(
            controller: viewModel.dateController,
            withBorder: true,
            placeholder: 'Select date',
            onTap: () => viewModel.showADatePicker(context),
            readOnly: true,
            trailing: const Icon(Icons.calendar_month),
            validator: (value) => AppUtils.emptyValidator(value),
          ),
          verticalSpaceSmall,
          BoxInputField(
            controller: viewModel.locController,
            withBorder: true,
            placeholder: 'Location',
            trailing: const Icon(Icons.location_city),
            validator: (value) => AppUtils.emptyValidator,
          )
        ],
      ),
    ));
  }
}
