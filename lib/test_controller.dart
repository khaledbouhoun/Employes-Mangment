import 'package:get/get.dart';
import 'package:tqyim_app/class/statusrequest.dart';
import 'package:tqyim_app/data/datasource/remote/auth/login_data.dart';
import 'package:tqyim_app/data/model/test_model.dart';

class TestController extends GetxController {
  LoginData loginData = LoginData(Get.find());

  StatusRequest statusRequest = StatusRequest.loading;

  ModelTest modelTest = ModelTest();

  List<ModelTest> data = [];

  void ontap() async {
    print('=========== 1');

    // var response = await loginData.getdata();

    // print("=============================== Controller $response ");
    // print('=========== 2');

    // List t = response;
    // data.addAll(t.map((e) => ModelTest.fromJson(e)));
    print('=========== 3');
    for (var element in data) {
      print(element.elvNo);
      print(element.elvNom);
      print(element.elvPrenom);
    }
    print('=========== 4');

    update();
  }
}
