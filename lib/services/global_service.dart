import 'package:stacked/stacked.dart';
import 'package:pkce/pkce.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class GlobalService with ListenableServiceMixin {
  GlobalService() {
    [_selectedHomeTabIndex, _pkcePair];
  }
  final PkcePair _pkcePair = PkcePair.generate();
  PkcePair get pkcePair => _pkcePair;
  int get selectedHomeTabIndex => _selectedHomeTabIndex;
  int _selectedHomeTabIndex = 0;
  set setIndex(int val) {
    _selectedHomeTabIndex = val;
    notifyListeners();
  }

  Future<bool> checkAndRequestLocationService() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openAppSettings();
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
    }
    return serviceEnabled;
  }

  Future<Position?> determinePosition() async {
    bool serviceEnabled;

    serviceEnabled = await checkAndRequestLocationService();
    if (!serviceEnabled) {
      return null;
    }
    checkLocationPermission();
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  Future checkLocationPermission() async {
    LocationPermission permission;
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return null;
    }
  }

  Future<String?> getLocalityFromLatLng() async {
    try {
      Position? position = await determinePosition();
      if (position == null) return "";
      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);
      if (placemarks.isNotEmpty) {
        final placemark = placemarks.first;
        return placemark.street;
      }
    } catch (e) {
      print("Error in reverse geocoding: $e");
    }
    return "";
  }
}
