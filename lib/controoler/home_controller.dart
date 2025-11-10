import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:http/http.dart' as http;
import 'package:tqyim_app/class/statusrequest.dart';
import 'package:tqyim_app/constant/linkapi.dart';
import 'package:tqyim_app/data/model/dossei_model.dart';
import 'package:tqyim_app/data/model/droit.dart';
import 'package:tqyim_app/data/model/job.dart';
import 'package:tqyim_app/data/model/employee.dart';
import 'package:tqyim_app/data/model/module.dart';
import 'package:tqyim_app/data/model/period.dart';
import 'package:tqyim_app/data/model/user_model.dart';
import 'package:tqyim_app/main.dart';

class HomeController extends GetxController {
  // 🧩 Services
  MyServices myServices = Get.find();
  AppLink link = Get.put(AppLink());

  // 🧠 UI Variables
  RxBool isLoading = false.obs;
  RxBool isLoadingModules = false.obs;
  RxBool isSaving = false.obs;
  RxBool? ischekSaveButton = true.obs;
  RxBool close = false.obs;
  // Droits
  RxBool droitAdd = false.obs;
  RxBool droitEdit = false.obs;
  RxBool droitDelete = false.obs;

  // 🎓 Data Lists
  List<Job> jobs = [];
  List<Employee> employee = [];
  List<Module> modules = [];
  List<Period> periods = [];
  Droit? droit;

  // ✏️ Notes controllers
  // List<TextEditingController> textEditingControllers = [];
  // List<FocusNode> focusNodes = [];
  // List<bool> showerror = [];

  // 🔽 Selected items
  Job? jobModuleselcted;
  Employee? employeeselcted;
  Period? perselcted;

  // 🌐 Data
  User? user;
  DossierModel? doss;
  String? anne;
  StatusRequest statusRequest = StatusRequest.none;
  List<dynamic> datas = [];

  // ✅ عند البدء
  @override
  void onInit() {
    super.onInit();
    user = Get.arguments['user'];
    doss = Get.arguments['doss'];
    anne = Get.arguments['anne'];
    onRefrech();
  }

  Future<void> onRefrech() async {
    isLoading.value = true;
    isSaving.value = false;
    ischekSaveButton!.value = false;

    await getJobs();
    await getDroits();
    await getPeriods(anne!);
    if (jobModuleselcted != null && employeeselcted != null && perselcted != null) {
      await getModules(employeeselcted!.employeeId!, jobModuleselcted!.jobId!);
    }

    isLoading.value = false;
  }

  // 🔄 تحميل الوظائف
  Future<void> getJobs() async {
    try {
      update();

      var response = await http.get(Uri.parse(link.job(user!.userId!, anne!)));
      print("Response body: ${response.body}");
      print("Response status: ${response.statusCode}");

      if (response.statusCode == 200) {
        List data = jsonDecode(response.body)['jobs'];
        jobs = data.map((e) => Job.fromJson(e)).toList();
      }
    } catch (e) {
      print("❌ Error in getuser: $e");
    } finally {
      update();
    }
  }

  // 🧑‍💼 تحميل العمال بناءً على الوظيفة
  Future<void> getemployee(String jobId) async {
    try {
      update();

      var response = await http.get(Uri.parse(link.employee(user!.userId!, jobId, anne!)));
      print("Response body: ${response.body}");
      print("Response status: ${response.statusCode}");

      if (response.statusCode == 200) {
        List data = jsonDecode(response.body)['employees'];
        employee = data.map((e) => Employee.fromJson(e)).toList();
      }
    } catch (e) {
      print("❌ Error in getemployee: $e");
    } finally {
      update();
    }
  }

  // 📚 تحميل المواد
  Future<void> getModules(String empId, String jobId) async {
    try {
      isLoadingModules.value = true;
      update();
      var response = await http.get(Uri.parse(link.modules(user!.userId!, empId, jobId, anne!, perselcted!.periodId!)));
      print("Response body: ${response.body}");
      print("Response status: ${response.statusCode}");

      if (response.statusCode == 200) {
        List data = jsonDecode(response.body)['modules'];
        modules = data.map((e) => Module.fromJson(e)).toList();
        // textEditingControllers = List.generate(modules.length, (_) => TextEditingController());
        // focusNodes = List.generate(modules.length, (_) => FocusNode());
        // showerror = List.generate(modules.length, (_) => false);
      }
    } catch (e) {
      print("❌ Error in getModules: $e");
    } finally {
      isLoadingModules.value = false;
      update();
    }
  }

  // 📆 تحميل الفترات
  Future<void> getPeriods(String anne) async {
    try {
      var response = await http.get(Uri.parse(link.periods(anne)));
      print("Response body: ${response.body}");
      print("Response status: ${response.statusCode}");

      if (response.statusCode == 200) {
        List data = jsonDecode(response.body)['periods'];
        periods = data.map((e) => Period.fromJson(e)).toList();
      }
    } catch (e) {
      print("❌ Error in getPeriods: $e");
    } finally {
      update();
    }
  }

  Future<void> getDroits() async {
    try {
      var response = await http.get(Uri.parse(link.droits(user!.userId!)));
      print("Response body: ${response.body}");
      print("Response status: ${response.statusCode}");

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        droit = Droit.fromJson(data);
        droitAdd.value = false;
        droitEdit.value = false;
        droitDelete.value = false;
        if (droit!.droits!.contains('02')) {
          droitAdd.value = true;
        }
        if (droit!.droits!.contains('03')) {
          droitEdit.value = true;
        }
        if (droit!.droits!.contains('04')) {
          droitDelete.value = true;
        }
      }
    } catch (e) {
      print("❌ Error in getDroits: $e");
    } finally {
      update();
    }
  }

  // ✅ عند اختيار الوظيفة
  void onchangjobById(String? jobId) {
    jobModuleselcted = jobs.firstWhereOrNull((j) => j.jobId == jobId);
    employeeselcted = null;
    perselcted = null;
    employee.clear();
    modules.clear();
    update();
    if (jobId != null) getemployee(jobId);
    getPeriods(anne!);
  }

  // ✅ عند اختيار العامل
  void onchangemployee(Employee? emp) async {
    employeeselcted = emp;
    modules.clear();
    perselcted = null;
    update();
  }

  // ✅ عند اختيار الفترة
  Future<void> onchangperiodById(String? perId) async {
    perselcted = periods.firstWhereOrNull((p) => p.periodId == perId);
    if (perselcted!.isClosed == '1') {
      close.value = true;
    } else {
      close.value = false;
    }

    modules.clear();
    await getModules(employeeselcted!.employeeId!, jobModuleselcted!.jobId!);
    chekSaveButton();

    update();
  }

  void textfeildchange(Module module) {
    String text = module.textController.text.trim();

    void restoreOldNote() {
      if (module.oldNote != -1) {
        double old = module.oldNote!;
        module.textController.text = old.toStringAsFixed(old == old.truncateToDouble() ? 0 : 2);
      } else {
        module.textController.text = "";
      }
    }

    // ✅ 1) Empty = Delete attempt
    if (text.isEmpty) {
      if (droitDelete.value) {
        if (module.oldNote == -1) {
          module.textController.text = "";
          module.note = -1;
          module.isDeleted.value = false;
          module.isEdited.value = false;
          module.isAdded.value = false;
        } else {
          module.note = -1;
          module.isDeleted.value = true;
          module.isEdited.value = false;
          module.isAdded.value = false;
          module.showError.value = "";
        }
      } else {
        module.showError.value = "لا يمكنك حذف العلامة";
        restoreOldNote();
      }
      chekSaveButton();
      return;
    }

    // ✅ 2) parse number
    double? enteredNote = double.tryParse(text);

    if (enteredNote == null) {
      module.showError.value = "الرجاء إدخال رقم صحيح";
      restoreOldNote();
      chekSaveButton();
      update();
      return;
    }

    bool isEdit = module.oldNote != -1;
    bool hasRight = isEdit ? droitEdit.value : droitAdd.value;

    // ✅ 3) PRIORITY: تحقق من الصلاحية قبل المعدل
    if (!hasRight) {
      module.showError.value = isEdit ? "لا يمكنك تعديل العلامة" : "لا يمكنك إضافة العلامة";
      restoreOldNote();
      chekSaveButton();
      update();
      return;
    }

    // ✅ 4) المعدل → فقط بعد التأكد من الصلاحية
    if (enteredNote > module.averageGrade) {
      module.showError.value = "العلامة لا يجب أن تتجاوز ${module.averageGrade}";
      restoreOldNote();
      chekSaveButton();
      update();
      return;
    }

    // ✅ 5) Compare to old note
    if (enteredNote != module.oldNote) {
      module.note = enteredNote;
      module.isDeleted.value = false;

      if (isEdit) {
        module.isEdited.value = true;
        module.isAdded.value = false;
      } else {
        module.isAdded.value = true;
        module.isEdited.value = false;
      }

      module.showError.value = "";
    } else {
      module.showError.value = "";
    }

    chekSaveButton();
    update();
  }

  // ✅ التحقق من صحة البيانات
  void chekSaveButton() {
    ischekSaveButton!.value = modules.any((m) => m.showError.value.isEmpty && (m.isAdded.value || m.isEdited.value || m.isDeleted.value));
    print("ischekSaveButton: ${ischekSaveButton!.value}");
  }

  Map<String, dynamic> buildSaveData(
    Module module,
  ) {
    // ✅ تحديد نوع العملية
    String insertOrUpdate = "none";

    if (module.isAdded.value && module.note != -1) {
      insertOrUpdate = "insert"; // إضافة
    } else if (module.isEdited.value && module.note != -1) {
      insertOrUpdate = "update"; // تعديل
    } else if (module.isDeleted.value) {
      insertOrUpdate = "delete"; // حذف
    }

    // تحويل note ل String

    return <String, dynamic>{
      'Base': doss!.dosBdd,
      'anee': anne,
      'period': perselcted!.periodId!,
      'user': user!.userId,
      'job_id': jobModuleselcted!.jobId,
      'employee_id': employeeselcted!.employeeId,
      'module_id': module.moduleId,
      'note': module.note,
      'insertorupdate': insertOrUpdate,
    };
  }

  // 💾 حفظ البيانات
  Future<void> save() async {
    isSaving.value = true;

    try {
      for (var module in modules.where((m) => m.isAdded.value || m.isEdited.value || m.isDeleted.value)) {
        print(
            "Preparing to save module: ${module.moduleId}, note: ${module.note}, isAdded.value: ${module.isAdded.value}, isEdited.value: ${module.isEdited.value}");
        final data = buildSaveData(
          module,
        );
        print("Saving data: $data");

        var response = await http.post(
          Uri.parse(link.savedata()),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(data),
        );
        if (response.statusCode == 200) {
          print("✅ Saved module ${module.moduleId} successfully.");
        } else {
          print("❌ Failed to save module ${module.moduleId}. Status code: ${response.statusCode}");
        }
      }
    } catch (e) {
      print("❌ Error in save: $e");
    } finally {
      isSaving.value = false;
      ischekSaveButton!.value = false;
      if (jobModuleselcted != null && employeeselcted != null && perselcted != null) {
        await getModules(employeeselcted!.employeeId!, jobModuleselcted!.jobId!);
      }
      isSaving.value = false;
    }
  }
}

// class HomeController extends GetxController {
//   // 🧠 Dependencies
//   final LoginData loginData = LoginData(Get.find());
//   final MyServices myServices = Get.find();
//   AppLink appLink = Get.find<AppLink>();

//   // 🔄 State
//   StatusRequest statusRequest = StatusRequest.loading;
//   bool isLoading = false;
//   RxBool isSaving = false.obs;
//   bool enable = false;
//   bool sumbit = false;
//   bool buttondelete = false;

//   // 🔐 User info
//   User? user;
//   String? base;
//   String? anne;
//   String? name;

//   // 🧩 Reactive variables
//   RxBool close = true.obs;
//   RxBool? ischekSaveButton = true.obs;
//   RxBool savebutton = false.obs;

//   // 📋 Data models
//   JobModule? jobModuleselcted;
//   employee? employeeselcted;
//   PerModel? perselcted;

//   // 📦 Lists
//   List<JobModule> jobs = <JobModule>[];
//   List<employee> employee = [];
//   List<Modules> modules = [];
//   List<PerModel> periods = [];
//   List<JobData> jobdata = [];
//   List<EmployesData> employesdata = [];
//   List<ModuleData> moduledata = [];
//   List<NoteData> notedata = [];

//   // 📑 Form controls
//   List<TextEditingController> textEditingControllers = [];
//   List<FocusNode> focusNodes = [];
//   List<VoidCallback> focusNodeListeners = [];
//   List<bool> showerror = [];
//   List datas = [];

//   // 🔢 Helper objects
//   EmployesData h = EmployesData();
//   FilteringTextInputFormatter filter = FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'));

//   // ------------------------------
//   // 🧭 Controller lifecycle
//   // ------------------------------

//   @override
//   void onInit() {
//     user = Get.arguments['user'];
//     base = Get.arguments['base'];
//     anne = Get.arguments['anne'];
//     name = 'المقيم : ${user!.usernom} ${user!.userprenom}';
//     getuser();
//     super.onInit();
//   }

//   @override
//   void onClose() {
//     _clearFocusNodesAndListeners();
//     super.onClose();
//   }

//   // ------------------------------
//   // 🧩 Permissions & Access Control
//   // ------------------------------

//   void droitacees(List responsedroits) {
//     buttondelete = responsedroits.contains('04');
//     enable = responsedroits.contains('02') || responsedroits.contains('03');
//   }

//   // ------------------------------
//   // 👥 Employee & Module Selection
//   // ------------------------------

//   void toemployee() {
//     employee.clear();
//     update();

//     for (var element in jobs.where((e) => e == jobModuleselcted)) {
//       employee.addAll(element.employee!);
//       update();
//     }

//     update();
//   }

//   void tomodule() {
//     modules.clear();
//     textEditingControllers.clear();
//     showerror.clear();
//     _clearFocusNodesAndListeners();
//     update();

//     List<Modules> kl = [];

//     if (jobModuleselcted == null) return;

//     if (jobs.any((e) => e.jobId == jobModuleselcted!.jobId)) {
//       JobModule jobModule = jobs.firstWhere((e) => e.jobId == jobModuleselcted!.jobId);

//       if (jobModule.employee!.any((e) => e.employeeId == employeeselcted!.employeeId)) {
//         employee employee = jobModule.employee!.firstWhere((e) => e.employeeId == employeeselcted!.employeeId);

//         for (var r in periods) {
//           for (var element in employee.modules!) {
//             Modules m = Modules(
//               moduleId: element.moduleId,
//               moduleName: element.moduleName,
//               averagegrade: element.averagegrade,
//               note: notedata
//                   .firstWhere(
//                     (s) => s.employeeId == employeeselcted!.employeeId && s.moduleId == element.moduleId && s.per == r.aNPPER,
//                     orElse: () => NoteData(
//                       employeeId: employeeselcted!.employeeId,
//                       moduleId: element.moduleId,
//                       note: "",
//                     ),
//                   )
//                   .note,
//               perd: element.perd,
//             );
//             kl.add(m);
//           }

//           r.modules!.clear();
//           r.modules!.addAll(kl);

//           jobs
//               .firstWhere((e) => e.jobId == jobModuleselcted!.jobId)
//               .employee!
//               .firstWhere((a) => a.employeeId == employeeselcted!.employeeId)
//               .modules = r.modules;

//           update();
//           kl.clear();
//         }
//       }
//     }

//     if (perselcted != null) {
//       tpporiod();
//     }
//   }

//   void tpporiod() {
//     modules.clear();
//     textEditingControllers.clear();
//     showerror.clear();
//     focusNodes.clear();

//     for (var listener in focusNodeListeners) {
//       for (var node in focusNodes) {
//         node.removeListener(listener);
//       }
//     }

//     focusNodeListeners.clear();
//     datas.clear();
//     update();

//     for (var element in periods.where((e) => e.aNPPER == perselcted!.aNPPER)) {
//       modules.addAll(element.modules!);
//       update();
//     }

//     for (var element in modules.where((e) => e.note != null)) {
//       textEditingControllers.add(TextEditingController(text: element.note.toString() ?? ''));
//       focusNodes.add(FocusNode());
//       showerror.add(false);
//     }

//     for (var i = 0; i < focusNodes.length; i++) {
//       listener() {
//         if (!focusNodes[i].hasFocus) {
//           textfeilsumbit(textEditingControllers[i].text, i);
//         }
//       }

//       focusNodes[i].addListener(listener);
//       focusNodeListeners.add(listener);
//     }

//     update();
//   }

//   // ------------------------------
//   // 📥 On Change Dropdown
//   // ------------------------------
//   void onchangjob(JobModule? value) {
//     jobModuleselcted = value;
//     employeeselcted = null;
//     modules.clear();
//     textEditingControllers.clear();
//     showerror.clear();
//     _clearFocusNodesAndListeners();
//     perselcted = null;
//     ischekSaveButton!.value = true;
//     toemployee();
//     update();
//   }

//   /// Select a job by its id. This is used by the UI dropdown which passes the
//   /// job id (String) as the dropdown value to avoid object-equality / duplicate
//   /// instance issues in the Dropdown widget.
//   void onchangjobById(String? jobId) {
//     if (jobId == null) {
//       jobModuleselcted = null;
//     } else {
//       jobModuleselcted = jobs.where((e) => e.jobId == jobId).isNotEmpty ? jobs.firstWhere((e) => e.jobId == jobId) : null;
//     }

//     employeeselcted = null;
//     modules.clear();
//     textEditingControllers.clear();
//     showerror.clear();
//     _clearFocusNodesAndListeners();
//     perselcted = null;
//     ischekSaveButton!.value = true;
//     toemployee();
//     update();
//   }

//   void onchangemployee(employee? value) {
//     employeeselcted = value;
//     modules.clear();
//     textEditingControllers.clear();
//     showerror.clear();
//     _clearFocusNodesAndListeners();
//     perselcted = null;
//     ischekSaveButton!.value = true;
//     update();
//   }

//   void onchangperiod(PerModel? value) {
//     perselcted = value;
//     modules.clear();
//     textEditingControllers.clear();
//     showerror.clear();
//     _clearFocusNodesAndListeners();
//     ischekSaveButton!.value = true;
//     tomodule();
//     update();
//   }

//   /// Select a period by its id (aNPPER). This mirrors `onchangperiod(PerModel?)`
//   /// but accepts a string id from the Dropdown which avoids object identity
//   /// problems when the periods list is reloaded.
//   void onchangperiodById(String? perId) {
//     if (perId == null) {
//       perselcted = null;
//     } else {
//       perselcted = periods.where((e) => e.aNPPER == perId).isNotEmpty ? periods.firstWhere((e) => e.aNPPER == perId) : null;
//     }
//     if (perselcted?.aNPCLOSE == '1') {
//       close.value = false;
//     } else {
//       close.value = true;
//     }
//     modules.clear();
//     textEditingControllers.clear();
//     showerror.clear();
//     _clearFocusNodesAndListeners();
//     ischekSaveButton!.value = true;
//     tomodule();
//     update();
//   }

//   // ------------------------------
//   // 📥 Data Fetching & Sync
//   // ------------------------------

//   Future<void> getuser() async {
//     print("/////////////////////////////  ${jobModuleselcted?.jobName}");
//     print("/////////////////////////////  ${employeeselcted?.employeeName}");
//     print("/////////////////////////////  ${perselcted?.aNPPER}");
//     isLoading = true;
//     update();

//     var response = await loginData.getjobsid('${user!.userId}', anne!);
//     var response2 = await loginData.getdatainfo('${user!.userId}', base!, anne!);

//     List responsedroits = response['droits'] ?? [];
//     List response3 = response['jobs'];

//     List<Map<String, dynamic>> responsejobs = [];
//     List<Map<String, dynamic>> responseemployee = [];
//     List<Map<String, dynamic>> responsemodules = [];
//     List<Map<String, dynamic>> responsenote = [];
//     List<Map<String, dynamic>> responseperiods = [];

//     jobdata.clear();
//     employesdata.clear();
//     moduledata.clear();
//     notedata.clear();

//     if (response2 is Map) {
//       if (response2.containsKey('JobData')) responsejobs = List<Map<String, dynamic>>.from(response2['JobData']);
//       if (response2.containsKey('EmployesData')) responseemployee = List<Map<String, dynamic>>.from(response2['EmployesData']);
//       if (response2.containsKey('ModuleData')) responsemodules = List<Map<String, dynamic>>.from(response2['ModuleData']);
//       if (response2.containsKey('NoteData')) responsenote = List<Map<String, dynamic>>.from(response2['NoteData']);
//       if (response2.containsKey('period')) responseperiods = List<Map<String, dynamic>>.from(response2['period']);
//     }

//     droitacees(responsedroits);

//     jobs = response3.map((e) => JobModule.fromJson(e)).toList();
//     jobdata = responsejobs.map((e) => JobData.fromJson(e)).toList();
//     employesdata = responseemployee.map((e) => EmployesData.fromJson(e)).toList();
//     moduledata = responsemodules.map((e) => ModuleData.fromJson(e)).toList();
//     notedata = responsenote.map((e) => NoteData.fromJson(e)).toList();
//     periods = responseperiods.map((e) => PerModel.fromJson(e)).toList();

//     for (var job in jobs) {
//       final jobDataMatch = jobdata.where((element) => element.jobId == job.jobId);
//       job.jobName = jobDataMatch.isNotEmpty ? jobDataMatch.first.jobName : 'Unknown Job';

//       for (var employe in job.employee!) {
//         final employeeDataMatch = employesdata.where((element) => element.employeeId == employe.employeeId);
//         employe.employeeName = employeeDataMatch.isNotEmpty ? employeeDataMatch.first.employeeName : 'Unknown Employe';

//         for (var module in employe.modules!) {
//           if (moduledata.any((e) => e.moduleId == module.moduleId)) {
//             module.moduleName = moduledata.firstWhere((e) => e.moduleId == module.moduleId).moduleName;
//             module.averagegrade = moduledata.firstWhere((e) => e.moduleId == module.moduleId).averageGrade;
//           } else {
//             module.moduleName = 'Unknown module';
//             module.averagegrade = '0';
//           }

//           final noteDataMatch = notedata.where(
//             (e) => e.moduleId == module.moduleId && e.employeeId == employe.employeeId,
//           );
//           if (noteDataMatch.isNotEmpty) {
//             module.note = noteDataMatch.first.note;
//             module.perd = noteDataMatch.first.per;
//           } else {
//             module.note = '';
//             module.perd = '';
//           }
//         }
//       }
//     }

//     isLoading = false;

//     print("/////////////////////////////2  ${jobModuleselcted?.jobName}");
//     print("///////////////////////////// 2 ${employeeselcted?.employeeName}");
//     print("///////////////////////////// 2 ${perselcted?.aNPPER}");
//     update();
//   }

//   // ------------------------------
//   // ✏️ Data Manipulation
//   // ------------------------------

//   void textfeildchange(String text, int index) {
//     print("--$text");
//     savedata();

//     if ('.'.allMatches(text).length > 1) {
//       text = text.substring(0, text.lastIndexOf('.'));
//       print("--R$text");
//       textEditingControllers[index].text = text;
//       update();
//     }

//     if (text.isNotEmpty) {
//       if (text.isNum && double.parse(text) > double.parse(modules[index].averagegrade!)) {
//         showerror[index] = true;
//       } else {
//         showerror[index] = false;
//       }
//       update();
//     }
//   }

//   void savedata() {
//     datas.clear();
//     update();
//     try {
//       for (var kk in jobs.firstWhere((e) => e.jobId == jobModuleselcted!.jobId).employee!) {
//         for (var element in kk.modules!.where((e) => e.note != null && e.note != '')) {
//           Map<String, String?> data = {};
//           for (var element in notedata
//               .where((elem) => elem.moduleId == element.moduleId && elem.employeeId == kk.employeeId && elem.per == perselcted!.aNPPER)) {
//             print("---element.note ${element.note}\n");
//             print(
//                 "---element state ${(notedata.any((elem) => elem.moduleId == element.moduleId && elem.employeeId == kk.employeeId && elem.per == perselcted!.aNPPER) && element.note != notedata.firstWhere((elem) => elem.moduleId == element.moduleId && elem.employeeId == kk.employeeId).note)}\n");
//           }
//           if (notedata
//                   .any((elem) => elem.moduleId == element.moduleId && elem.employeeId == kk.employeeId && elem.per == perselcted!.aNPPER) &&
//               element.note != notedata.firstWhere((elem) => elem.moduleId == element.moduleId && elem.employeeId == kk.employeeId).note) {
//             data = {
//               'Base': base,
//               'anee': anne,
//               'period': perselcted!.aNPPER,
//               'user': '${user!.userId}',
//               'job_id': jobModuleselcted!.jobId,
//               'employee_id': kk.employeeId,
//               'module_id': element.moduleId,
//               'note': element.note,
//               'insertorupdate': 'update',
//             };
//             datas.addIf(
//               !datas.contains(data) &&
//                   periods
//                       .firstWhere((element) => element.aNPPER == perselcted!.aNPPER)
//                       .modules!
//                       .any((eml) => eml.moduleId == element.moduleId),
//               data,
//             );
//           } else if (!notedata
//               .any((elem) => elem.moduleId == element.moduleId && elem.employeeId == kk.employeeId && elem.per == perselcted!.aNPPER)) {
//             data = {
//               'Base': base,
//               'anee': anne,
//               'period': perselcted!.aNPPER,
//               'user': '${user!.userId}',
//               'job_id': jobModuleselcted!.jobId,
//               'employee_id': kk.employeeId,
//               'module_id': element.moduleId,
//               'note': element.note,
//               'insertorupdate': 'insert',
//             };
//             datas.addIf(!datas.contains(data), data);
//           }
//           print("///////////////////////////// data $data");
//         }
//       }
//     } catch (e) {
//       print("Error: $e");
//     }
//   }

//   // void savedata() {
//   //   datas.clear();

//   //   JobModule? selectedJob = jobs.firstWhereOrNull(
//   //     (job) => job.jobId == jobModuleselcted?.jobId,
//   //   );

//   //   if (selectedJob == null || perselcted == null || user == null) return;

//   //   final selectedPeriod = perselcted!.aNPPER;
//   //   final periodModules = periods.firstWhereOrNull((p) => p.aNPPER == selectedPeriod)?.modules?.map((m) => m.moduleId);
//   //   print("....period $selectedPeriod  ..................lenth ${periodModules?.length}");

//   //   if (periodModules == null) return;

//   //   for (var element in selectedJob.employee!) {
//   //     for (var module in element.modules!) {
//   //       print("....period $selectedPeriod  ..................lenth");
//   //       print("-------- module.note ${module.moduleName}-${module.note}");
//   //     }
//   //   }

//   //   // 🔁 Loop through all employee and their modules
//   //   for (final employee in selectedJob.employee ?? <employee>[]) {
//   //     for (final module in employee.modules ?? <Modules>[]) {
//   //       final note = module.note;
//   //       if (note == null || note.isEmpty) continue;

//   //       final existing = notedata.firstWhereOrNull(
//   //         (n) => n.moduleId == module.moduleId && n.employeeId == employee.employeeId && n.per == selectedPeriod,
//   //       );

//   //       final shouldUpdate = existing != null && existing.note != note;
//   //       final shouldInsert = existing == null;

//   //       if (!shouldUpdate && !shouldInsert) continue;

//   //       // skip modules not in selected period
//   //       if (!periodModules.contains(module.moduleId)) continue;

  //       final data = <String, String?>{
  //         'Base': base,
  //         'anee': anne,
  //         'period': selectedPeriod,
  //         'user': '${user!.userId}',
  //         'job_id': jobModuleselcted!.jobId,
  //         'employee_id': employee.employeeId,
  //         'module_id': module.moduleId,
  //         'note': note,
  //         'insertorupdate': shouldUpdate ? 'update' : 'insert',
  //       };
//   //       print("-------- data $data");

//   //       // Avoid duplicates
//   //       if (!datas.contains(data)) datas.add(data);
//   //     }
//   //   }
//   //   print("-------- datas length ${datas.length}");
//   //   savebutton.value = datas.isNotEmpty;
//   //   update();
//   // }

//   Future<void> save() async {
//     isSaving.value = true;
//     print("================>> Save1  ${jobModuleselcted?.jobName}");
//     print("================>> Save1  ${employeeselcted?.employeeName}");
//     print("================>> Save1  ${perselcted?.aNPPER}");
//     print("================>> Save1 ");
//     print("================>> Save1 jobs length ${jobs.length}");
//     print("================>> Save1 employee length ${employee.length}");
//     print("================>> Save1 periods length ${periods.length}");
//     print("================>> Save1 text editing controllers length ${textEditingControllers.length}");
//     print("================>> Save1 Focus Nodes length ${focusNodes.length}");
//     print("================>> Save1 datas length ${datas.length}");

//     if (datas.isNotEmpty) {
//       savebutton.value = true;
//       update();

//       try {
//         print('Saving data: $datas');

//         for (var data in datas) {
//           print('****************');
//           print('Saving data: $data');
//           print('****************');
//           final jsonString = jsonEncode(data);
//           await http.post(
//             Uri.parse(appLink.savedata()),
//             headers: {'Content-Type': 'application/json'},
//             body: jsonString,
//           );
//         }
//         savebutton.value = false;
//         await getuser();
//         modules.clear();
//         textEditingControllers.clear();
//         showerror.clear();
//         _clearFocusNodesAndListeners();
//         ischekSaveButton!.value = true;
//         tomodule();
//         Get.snackbar(
//           duration: const Duration(milliseconds: 1500),
//           'Success',
//           'تم الحفظ',
//           backgroundColor: Colors.green,
//           colorText: Colors.white,
//         );
//       } catch (e) {
//         isSaving.value = false;
//         Get.snackbar(
//           duration: const Duration(milliseconds: 1500),
//           'خطأ',
//           'لم يتم الحفظ',
//           backgroundColor: Colors.red,
//           colorText: Colors.white,
//         );
//       }
//     } else {
//       savebutton.value = false;
//       update();
//     }
//     print("================>> Save2  ${jobModuleselcted?.jobName}");
//     print("================>> Save2  ${employeeselcted?.employeeName}");
//     print("================>> Save2  ${perselcted?.aNPPER}");
//     print("================>> Save2 ");
//     print("================>> Save2 jobs length ${jobs.length}");
//     print("================>> Save2 employee length ${employee.length}");
//     print("================>> Save2 periods length ${periods.length}");
//     print("================>> Save2 text editing controllers length ${textEditingControllers.length}");
//     print("================>> Save2 Focus Nodes length ${focusNodes.length}");
//     print("================>> Save2 datas length ${datas.length}");
//     isSaving.value = false;
//   }

//   Future<void> deletenote(int index) async {
//     AppLink appLink = Get.find<AppLink>();
//     var data = {
//       'Base': base,
//       'anee': anne,
//       'period': perselcted!.aNPPER,
//       'user': '${user!.userId}',
//       'job_id': jobModuleselcted!.jobId,
//       'employee_id': employeeselcted!.employeeId,
//       'module_id': modules[index].moduleId,
//       'note': '1',
//       'insertorupdate': 'delete',
//     };

//     final jsonString = jsonEncode(data);

//     await http.post(
//       Uri.parse(appLink.savedata()),
//       headers: {'Content-Type': 'application/json'},
//       body: jsonString,
//     );

//     notedata.removeWhere((element) => element.moduleId == modules[index].moduleId && element.employeeId == employeeselcted!.employeeId);

//     jobs
//         .firstWhere((e) => e.jobId == jobModuleselcted!.jobId)
//         .employee!
//         .firstWhere((e) => e.employeeId == employeeselcted!.employeeId)
//         .modules!
//         .firstWhere((e) => e.moduleId == modules[index].moduleId)
//         .note = '';

//     textEditingControllers[index].text = '';

//     periods.firstWhere((e) => e.aNPPER == perselcted!.aNPPER).modules!.firstWhere((e) => e.moduleId == modules[index].moduleId).note = '';

//     update();
//   }

//   Future<void> textfeilsumbit(String text, int index) async {
//     if (buttondelete == false && text.isEmpty) {
//       Get.snackbar(
//         duration: const Duration(milliseconds: 1500),
//         'خطأ',
//         'لا يمكنك الحذف',
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );

//       textEditingControllers[index].text = modules[index].note!;
//       focusNodes[index].requestFocus();
//       update();
//     } else if (showerror[index]) {
//       Get.snackbar(
//         duration: const Duration(milliseconds: 1500),
//         'خطأ',
//         'لا يمكنك ادخال علامة اكبر من  ${modules[index].averagegrade}',
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//     } else if (buttondelete == true &&
//         text.isEmpty &&
//         periods.firstWhere((e) => e.aNPPER == perselcted!.aNPPER).modules![index].note != text) {
//       Get.defaultDialog(
//         backgroundColor: AppColor.background,
//         title: "الحذف",
//         titleStyle: const TextStyle(color: AppColor.redColor, fontWeight: FontWeight.bold),
//         middleText: "هل تريد حذف هذه العلامة",
//         middleTextStyle: const TextStyle(color: AppColor.redColor, fontWeight: FontWeight.bold, fontSize: 16),
//         actions: [
//           ElevatedButton(
//             style: ButtonStyle(
//               shape: WidgetStatePropertyAll(
//                 RoundedRectangleBorder(
//                   side: const BorderSide(color: AppColor.redColor, width: 1),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               backgroundColor: WidgetStateProperty.all(AppColor.white),
//             ),
//             onPressed: () {
//               Get.back();
//               textEditingControllers[index].text = modules[index].note!;
//               focusNodes[index].requestFocus();
//             },
//             child: const Text("لا", style: TextStyle(fontSize: 20, color: AppColor.redColor)),
//           ),
//           ElevatedButton(
//             style: ButtonStyle(
//               shape: WidgetStatePropertyAll(
//                 RoundedRectangleBorder(
//                   side: const BorderSide(color: AppColor.redColor, width: 1),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               backgroundColor: WidgetStateProperty.all(AppColor.redColor),
//             ),
//             onPressed: () async {
//               if (buttondelete == true) {
//                 await deletenote(index);
//                 Get.back();
//                 Get.snackbar(
//                   duration: const Duration(milliseconds: 700),
//                   ' الحذف',
//                   'تم الحذف بنجاح',
//                   backgroundColor: Colors.green,
//                   colorText: Colors.white,
//                 );
//               }
//             },
//             child: const Text("نعم", style: TextStyle(fontSize: 20, color: AppColor.white)),
//           ),
//         ],
//       );
//     } else if (text.isNotEmpty &&
//         !showerror[index] &&
//         modules[index].note != null &&
//         text != '' &&
//         periods.firstWhere((e) => e.aNPPER == perselcted!.aNPPER).modules![index].note != text) {
//       jobs
//           .firstWhere((e) => e.jobId == jobModuleselcted!.jobId)
//           .employee!
//           .firstWhere((e) => e.employeeId == employeeselcted!.employeeId)
//           .modules!
//           .firstWhere((e) => e.moduleId == modules[index].moduleId)
//           .note = text;

//       savedata();
//     }

//     focusNodes[index].unfocus();
//     update();
//   }

//   // ------------------------------
//   // 🧹 Utility
//   // ------------------------------

//   void _clearFocusNodesAndListeners() {
//     for (var listener in focusNodeListeners) {
//       for (var node in focusNodes) {
//         node.removeListener(listener);
//       }
//     }
//     for (var node in focusNodes) {
//       node.dispose();
//     }
//     focusNodeListeners.clear();
//     focusNodes.clear();
//   }

//   void chekSaveButton() {
//     ischekSaveButton!.value = showerror.contains(true) ? false : true;
//     update();
//   }
// }
