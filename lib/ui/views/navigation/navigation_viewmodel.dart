import 'package:onboarding_screen/app/app.locator.dart';
import 'package:onboarding_screen/services/global_service.dart';
import 'package:stacked/stacked.dart';

class NavigationViewModel extends BaseViewModel {
  final globalService = locator<GlobalService>();
  int get selectedHomeTabIndex => globalService.selectedHomeTabIndex;

  setSelectedHomeTabIndex(value) {
    globalService.setIndex = value;
    notifyListeners();
  }

  List<ListenableServiceMixin> get listenableServices => [globalService];
}
