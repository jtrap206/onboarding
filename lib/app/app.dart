import 'package:onboarding_screen/ui/bottom_sheets/notice/notice_sheet.dart';
import 'package:onboarding_screen/ui/dialogs/info_alert/info_alert_dialog.dart';
import 'package:onboarding_screen/ui/views/home/home_view.dart';
import 'package:onboarding_screen/ui/views/startup/startup_view.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:onboarding_screen/ui/views/onboarding/onboarding_view.dart';
import 'package:onboarding_screen/ui/views/steps/steps_view.dart';
import 'package:onboarding_screen/ui/views/navigation/navigation_view.dart';
import 'package:onboarding_screen/services/global_service.dart';
import 'package:onboarding_screen/ui/views/dashboard/dashboard_view.dart';
// @stacked-import

@StackedApp(
  routes: [
    MaterialRoute(page: HomeView),
    MaterialRoute(page: StartupView),
    MaterialRoute(page: OnboardingView),
    MaterialRoute(page: StepsView),
    MaterialRoute(page: NavigationView),
    MaterialRoute(page: DashboardView),
// @stacked-route
  ],
  dependencies: [
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: GlobalService),
// @stacked-service
  ],
  bottomsheets: [
    StackedBottomsheet(classType: NoticeSheet),
    // @stacked-bottom-sheet
  ],
  dialogs: [
    StackedDialog(classType: InfoAlertDialog),
    // @stacked-dialog
  ],
)
class App {}
