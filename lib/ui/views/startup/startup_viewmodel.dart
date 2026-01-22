import 'package:onboarding_screen/services/global_service.dart';
import 'package:stacked/stacked.dart';
import 'package:onboarding_screen/app/app.locator.dart';
import 'package:onboarding_screen/app/app.router.dart';
import 'package:stacked_services/stacked_services.dart';

class StartupViewModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();
  final global = locator<GlobalService>();

  // Place anything here that needs to happen before we get into the application
  Future runStartupLogic() async {
    await Future.delayed(const Duration(seconds: 3));
    global.checkAndRequestLocationService();
    global.checkLocationPermission();

    // This is where you can make decisions on where your app should navigate when
    // you have custom startup logic

    _navigationService.replaceWithNavigationView();
  }
}
