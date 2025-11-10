import 'package:get/get.dart';
import 'package:tqyim_app/class/crud.dart';
import 'package:tqyim_app/constant/linkapi.dart';

class InitialBindings extends Bindings {
  @override
  void dependencies() {
    // Start
    Get.put(Crud());
    // Get.lazyPut(() => TestController());
    Get.put(AppLink());
  }
}
