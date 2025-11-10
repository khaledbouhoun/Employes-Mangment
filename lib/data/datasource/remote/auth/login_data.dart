// c:\Projects\tqyim_app\lib\data\datasource\remote\auth\login_data.dart
import 'package:get/get.dart';
import 'package:tqyim_app/class/crud.dart';
import 'package:tqyim_app/constant/linkapi.dart';

class LoginData {
  Crud crud;
  LoginData(this.crud);
  Future getdata(String data) async {
    AppLink appLink = Get.find<AppLink>();

    var response = await crud.getData(appLink.getuserUrl(data));
    return response.fold((l) => l, (r) => r);
  }

  Future getjobsid(String data, String anne) async {
    AppLink appLink = Get.find<AppLink>();

    var response = await crud.getData(appLink.getJobidUrl(data, anne));
    print("-----------url getjobsid: ${appLink.getJobidUrl(data, anne)}");
    return response.fold((l) => l, (r) => r);
  }

  Future getdatainfo(String data, String base, String anne) async {
    AppLink appLink = Get.find<AppLink>();

    var response = await crud.getData(appLink.getgetdatainfoUrl(data, base, anne));
    print("-----------url getdatainfo: ${appLink.getgetdatainfoUrl(data, base, anne)}");
    return response.fold((l) => l, (r) => r);
  }

  Future getanne(String base) async {
    AppLink appLink = Get.find<AppLink>();

    var response = await crud.getData(appLink.getanne());
    return response.fold((l) => l, (r) => r);
  }

  Future getdossie() async {
    AppLink appLink = Get.find<AppLink>();

    var response = await crud.getData(appLink.getDossieUrl());
    return response.fold((l) => l, (r) => r);
  }

  Future<Object> savedata(List<Map<String, dynamic>> data) async {
    AppLink appLink = Get.find<AppLink>();

    var response = await crud.postData(appLink.savedata(), data);
    return response.fold((l) => l, (r) => r);
  }
}
