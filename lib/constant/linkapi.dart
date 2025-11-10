import 'package:get/get.dart';
import 'package:tqyim_app/main.dart';

class AppLink extends GetxController {
  MyServices myServices = Get.find();

  late String? basesys;
  late String? baseData;
  late String? server;
  late String? port;

  late String path;

  // 🧩 بناء رابط السيرفر
  String sretuen() {
    basesys = myServices.sharedPreferences.getString("BaseSys");
    baseData = myServices.sharedPreferences.getString("BaseData");
    server = myServices.sharedPreferences.getString("server");
    port = myServices.sharedPreferences.getString("port");

    if (server == null || port == null || server!.isEmpty || port!.isEmpty) {
      return "";
    }

    path = "http://$server:$port";
    return path;
  }

  // 📁 Dossiers
  String getDossieUrl() => "${sretuen()}/dossier";

  // 📅 Années
  String getanne() => "${sretuen()}/anee?Base=$baseData";

  // 👤 Utilisateur
  String getuserUrl(String id) => "${sretuen()}/user?DosNo=$id&BaseSys=$basesys";

  // 🧱 Jobs
  String job(String id, String anne) => "${sretuen()}/job?USRNO=$id&BaseData=$baseData&BaseSys=$basesys&USBANE=$anne";

  // 👥 Employees
  String employee(String id, String jobId, String anne) =>
      "${sretuen()}/employe?USRNO=$id&USBNIV=$jobId&BaseData=$baseData&BaseSys=$basesys&USBANE=$anne";

  // 📘 Modules
  String modules(String id, String empId, String jobId, String anne,String uspPer) =>
      "${sretuen()}/module?USRNO=$id&USBEMP=$empId&USBNIV=$jobId&BaseData=$baseData&BaseSys=$basesys&USBANE=$anne&USPPER=$uspPer";

  // 🧾 Notes
  String notes(String id, String anne, String per) =>
      "${sretuen()}/Notes?NOTRSP=$id&BaseData=$baseData&BaseSys=$basesys&NOTANE=$anne&NOTPER=$per";

  // ⏱ Periods
  String periods(String anne) => "${sretuen()}/Period?BaseData=$baseData&BaseSys=$basesys&ANEE=$anne";

  // 🔐 Droits
  String droits(String usrno) => "${sretuen()}/Droit?BaseSys=$basesys&USRNO=$usrno";

  // 💾 Save
  String savedata() => "${sretuen()}/save";

  String getJobidUrl(String id, String anne) => "${sretuen()}/jobid?USRNO=$id&BaseSys=$basesys&USBANE=$anne";
  String getgetdatainfoUrl(String id, String base, String anne) => "${sretuen()}/getdatainfo?USRNO=$id&Base=$base&ANEE=$anne";
}
