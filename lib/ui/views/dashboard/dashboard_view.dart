import 'package:flutter/material.dart';
import 'package:onboarding_screen/ui/views/dashboard/date_modal.dart';
import 'package:stacked/stacked.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import 'dashboard_viewmodel.dart';

class DashboardView extends StackedView<DashboardViewModel> {
  const DashboardView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    DashboardViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed:() => Navigator.pop(context), 
            icon: const Icon(Icons.close))
        ],
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    showCupertinoModalBottomSheet(
                      context: context, 
                      topRadius: const Radius.circular(30),
                      builder: (context) => Material(
                        child: DatePickerModal(
                          initialDate: DateTime.now(),
                          onDateSelected: (val) {},
                          onDateRangeSelected: (val, val2) {
                            
                          },
                        )
                      )
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal:14, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Row(
                      children: [
                        Text(
                         "Filter by",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ), 
                        ),
                        SizedBox(
                          width: 10
                        ),
                        Icon(
                          Icons.calendar_month,
                          color:Colors.grey
                        )
                      ]
                    )
                  )
                )
              ],
            ),
            )
        ],
      ),
    );
  }

  @override
  DashboardViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      DashboardViewModel();
}
