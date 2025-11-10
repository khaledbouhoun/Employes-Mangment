import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tqyim_app/constant/color.dart';
import 'package:tqyim_app/data/datasource/remote/auth/login_data.dart';
import 'package:tqyim_app/data/model/anne_model.dart';
import 'package:tqyim_app/data/model/dossei_model.dart';
import 'package:tqyim_app/data/model/user_model.dart';
import 'package:tqyim_app/main.dart';
import 'package:tqyim_app/view/screen/home.dart';
import 'package:tqyim_app/fonctions/handingdatacontroller.dart';
import 'package:tqyim_app/class/statusrequest.dart';

class LoginController extends GetxController {
  LoginData loginData = LoginData(Get.find());
  MyServices myServices = Get.find();

  User? userselcted;
  String? base;
  DossierModel? dossiesselcted;
  AnneModel? anneselcted;

  List<DossierModel> dossierModels = [];
  List<User> users = [];
  List<AnneModel> annes = [];

  String text = '';
  bool obscureText = true;
  RxBool connect = false.obs;
  TextEditingController paseword = TextEditingController();
  TextEditingController server = TextEditingController();
  TextEditingController port = TextEditingController();
  final formState = GlobalKey<FormState>(); // Key for the Form
  final formState2 = GlobalKey<FormState>(); // Key for the Form

  Future<void> getdossie() async {
    dossiesselcted = null;
    userselcted = null;
    anneselcted = null;
    paseword.clear();
    formState.currentState?.reset();
    update();
    try {
      var response = await loginData.getdossie();
      List t = response['Data'];
      dossierModels = t.map((e) => DossierModel.fromJson(e)).toList();
      var path = response['BaseSys'];

      myServices.sharedPreferences.setString('BaseSys', path);

      connect.value = true;
    } catch (e) {
      print('Eroor: $e');
      connect.value = false;
      Get.snackbar(duration: Duration(milliseconds: 3000), 'خطأ', 'خطأ في الإتصال', backgroundColor: Colors.red, colorText: Colors.white);
    }

    update();
  }

  List<Map<String, Object>> jobs = [];

  Future<void> getuser(DossierModel? dossiesselct) async {
    userselcted = null;
    update();
    var response = await loginData.getdata('${dossiesselct!.dosNo}');
    List t = response;
    users = t.map((e) => User.fromJson(e)).toList();

    update();
  }

  Future<void> getAnne(String basee) async {
    anneselcted = null;
    update();
    var response = await loginData.getanne(basee);

    // Use the handling helper to detect if the response is a StatusRequest (error)
    StatusRequest stat = handlingData(response);

    if (stat == StatusRequest.success) {
      // response should be a List when successful; handle both raw List and wrapped Map
      List t;
      if (response is List) {
        t = response;
      } else if (response is Map && response.containsKey('Data')) {
        t = response['Data'];
      } else {
        t = [];
      }

      annes = t.map((e) => AnneModel.fromJson(e)).toList();
    } else {
      // on failure, clear list and show an error message
      annes = [];
      Get.snackbar(
        duration: Duration(milliseconds: 2500),
        'خطأ',
        'خطأ في جلب المواسم',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }

    update();
  }

  void prameterrouter() {
    Get.defaultDialog(
        title: 'تغيير الخادم',
        titleStyle: TextStyle(
          color: AppColor.primaryColor,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: AppColor.background,
        content: Form(
          key: formState2,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Server',
                          style: TextStyle(color: AppColor.primaryColor, fontFamily: "Nunito", fontSize: 16, fontWeight: FontWeight.w600)),
                      TextFormField(
                        controller: server,
                        style: const TextStyle(color: AppColor.black, fontFamily: "Nunito", fontSize: 16, fontWeight: FontWeight.w600),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'you must enter a Server';
                          }
                          return null;
                        },
                        keyboardType: TextInputType.url,
                        textInputAction: TextInputAction.next,
                        cursorColor: AppColor.primaryColor,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColor.white,
                          labelStyle: TextStyle(color: AppColor.black, fontWeight: FontWeight.w600),
                          hintText: '192.168.1.1',
                          hintStyle: TextStyle(color: Colors.grey),
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: AppColor.primaryColor),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: AppColor.primaryColor),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          border: OutlineInputBorder(
                            borderSide: const BorderSide(color: AppColor.primaryColor),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Port',
                          style: TextStyle(color: AppColor.primaryColor, fontFamily: "Nunito", fontSize: 16, fontWeight: FontWeight.w600)),
                      TextFormField(
                        controller: port,
                        style: const TextStyle(color: AppColor.black, fontFamily: "Nunito", fontSize: 16, fontWeight: FontWeight.w600),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'you must enter a Port';
                          }
                          return null;
                        },
                        cursorColor: AppColor.primaryColor,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColor.white,
                          labelStyle: TextStyle(color: AppColor.black, fontWeight: FontWeight.w600),
                          hintStyle: TextStyle(color: Colors.grey),
                          hintText: '8181',
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: AppColor.primaryColor),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: AppColor.primaryColor),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          border: OutlineInputBorder(
                            borderSide: const BorderSide(color: AppColor.primaryColor),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 300,
                  height: 50,
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  child: MaterialButton(
                    elevation: 5,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    onPressed: () {
                      if (formState2.currentState!.validate()) {
                        myServices.sharedPreferences.setString('server', server.text.trim());
                        myServices.sharedPreferences.setString('port', port.text.trim());

                        getdossie();
                        update();
                        Get.back();
                      }
                      update();
                    },
                    color: AppColor.primaryColor,
                    child: Text('إتصال', style: const TextStyle(color: AppColor.background, fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                )
              ],
            ),
          ),
        ));
  }

  bool chekPassword(String pass) {
    String chekpassword = md5.convert(paseword.text.codeUnits).toString();
    if (chekpassword.toUpperCase() == pass.toUpperCase()) {
      return true;
    } else {
      return false;
    }
  }

  void login() {
    if (userselcted != null && dossiesselcted != null && anneselcted != null && formState.currentState!.validate()) {
      // if (chekPassword(userselcted!.userPass!)) {
      //   paseword.clear();
      paseword.clear();
      formState.currentState?.reset();
      Get.off(() => Home(), arguments: {'user': userselcted, 'base': base!, 'anne': anneselcted!.aNENO, 'doss': dossiesselcted});
      // } else {
      //   Get.snackbar(
      //       duration: Duration(milliseconds: 1500), 'خطأ', 'كلمة المرور غير صحيحة', backgroundColor: Colors.red, colorText: Colors.white);
      // }
    }
  }

  @override
  void onReady() {
    if (myServices.sharedPreferences.getString('server') == null && myServices.sharedPreferences.getString('port') == null) {
      server.clear();
      port.clear();
      prameterrouter();
    } else {
      server.text = myServices.sharedPreferences.getString('server')!;
      port.text = myServices.sharedPreferences.getString('port')!;

      getdossie();
    }

    super.onReady();
  }
}
