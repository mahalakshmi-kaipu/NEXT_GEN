import 'package:get/get.dart';
import 'package:next_gen/app/modules/common/services/navigation_service.dart';

import '../controllers/common_controller.dart';

class CommonBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(NavigationService(), permanent: true);
    Get.lazyPut<CommonController>(
      () => CommonController(),
    );
  }
}
