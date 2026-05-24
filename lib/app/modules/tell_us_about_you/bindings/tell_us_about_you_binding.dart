import 'package:get/get.dart';

import '../controllers/tell_us_about_you_controller.dart';

class TellUsAboutYouBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TellUsAboutYouController>(
      () => TellUsAboutYouController(),
    );
  }
}
