import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:next_gen/app/modules/common/services/navigation_service.dart';

final navigationService = Get.find<NavigationService>();
void closeDialog() {
  if (Get.isDialogOpen ?? false) {
    Get.back();
  }
}

void showLoadingDialog() {
  Get.dialog(
    const Center(
      child: CircularProgressIndicator(),
    ),
    barrierDismissible: false,
  );
}

void closePopupMenu() {
  FocusManager.instance.primaryFocus?.unfocus();
}

Future<bool> onWillPop() async {
  // Add your exit dialog logic here if needed
  return true;
}

Future<bool> blockWillPop() async {
  return false;
}

void showToast({required String message, int duration = 1}) {
  Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.TOP,
    timeInSecForIosWeb: duration,
    textColor: Colors.white,
    backgroundColor: Colors.black,
    fontSize: 16.0,
  );
}
