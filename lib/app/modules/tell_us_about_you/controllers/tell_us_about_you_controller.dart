import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TellUsAboutYouController extends GetxController {
  Rx<String?> fullName = (null as String?).obs;
  Rx<String?> lastName = (null as String?).obs;
  Rx<String?> selectedGender = (null as String?).obs;

  bool get isFormValid =>
      fullName.value != null &&
      fullName.value!.trim().isNotEmpty &&
      lastName.value != null &&
      lastName.value!.trim().isNotEmpty &&
      selectedGender.value != null;

  final List<Map<String, dynamic>> genderOptions = [
    {'label': 'Male', 'icon': Icons.male_rounded},
    {'label': 'Female', 'icon': Icons.female_rounded},
    {'label': 'Prefer not to say', 'icon': Icons.do_not_disturb_on_rounded},
  ];
}
