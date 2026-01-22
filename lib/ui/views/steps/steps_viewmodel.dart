import 'package:flutter/material.dart';
import 'package:onboarding_screen/app/app.locator.dart';
import 'package:onboarding_screen/services/global_service.dart';
import 'package:stacked/stacked.dart';
import 'package:intl/intl.dart';

class StepsViewModel extends BaseViewModel {
  final summaryViewFormKey = GlobalKey<FormState>();
  final PageController _pageController = PageController();
  final global = locator<GlobalService>();

  TextEditingController descController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController timeController = TextEditingController();
  TextEditingController locController = TextEditingController();

  final int totalSteps = 5;
  Set<int> completedSteps = {0};
  int currentIndex = 0;

  PageController get pageController => _pageController;

  void setIndex(int index) {
    if (index >= 0 && index < totalSteps) {
      currentIndex = index;
      notifyListeners();
    }
  }

  Map<String, bool> incidentType = {
    'Traffic/accident': false,
    'Robbery/Theft': false,
    'Gender Based Violence': false,
    'Fire/arson': false,
    'Assault': false,
    'Death': false,
    'Any Other incident': false
  };
  List<String> selectedIncidentType = [];
  List<String> getSelectedIncidentTypes() {
    selectedIncidentType = incidentType.entries
        .where((entry) => entry.value)
        .map((entry) => entry.key)
        .toList();
    return selectedIncidentType;
  }

  bool get isNatureOfIncidentSelected => getSelectedIncidentTypes().isNotEmpty;
  setIncidentType(int index) {
    final key = incidentType.keys.elementAt(index);
    incidentType[key] = !incidentType[key]!;
    notifyListeners();
  }

  showAtimePicker(BuildContext context) {
    showTimePicker(
            context: context,
            initialTime: TimeOfDay.now(),
            initialEntryMode: TimePickerEntryMode.input)
        .then((value) {
      if (value != null) {
        timeController.text = value.format(context);
        notifyListeners();
      }
    });
  }

  showADatePicker(BuildContext context) {
    showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    ).then((value) {
      if (value != null) {
        final String formatedDate = DateFormat('dd/MM/yyyy').format(value);
        dateController.text = formatedDate;
        notifyListeners();
      }
    });
  }

  Future pickLocation() async {
    String? victimLocation;
    String? loc = await global.getLocalityFromLatLng();
    victimLocation = loc;
    locController.text = victimLocation!;
      notifyListeners();
  }

  @override
  void dispose() {
    super.dispose();
    descController.dispose();
    timeController.dispose();
    dateController.dispose();
    locController.dispose();
  }
}
