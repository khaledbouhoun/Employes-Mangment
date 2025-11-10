import 'package:animated_custom_dropdown/custom_dropdown.dart';

class JobModule with CustomDropdownListFilter {
  String? jobId;
  String? jobName;
  List<Employees>? employees;

  JobModule({this.jobId, this.jobName, this.employees});

  JobModule.fromJson(Map<String, dynamic> json) {
    jobId = json['job_id'];
    jobName = json['job_name'];
    if (json['employees'] != null) {
      employees = <Employees>[];
      json['employees'].forEach((v) {
        employees!.add(Employees.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['job_id'] = jobId!;
    data['job_name'] = jobName!;
    if (employees != null) {
      data['employees'] = employees!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  @override
  bool filter(String query) {
    return jobName!.toLowerCase().contains(query.toLowerCase());
  }
}

class Employees with CustomDropdownListFilter {
  String? employeeId;
  String? employeeName;
  List<Modules>? modules;

  Employees({this.employeeId, this.employeeName, this.modules});

  Employees.fromJson(Map<String, dynamic> json) {
    employeeId = json['employee_id'];
    employeeName = json['employee_name'];
    if (json['modules'] != null) {
      modules = <Modules>[];
      json['modules'].forEach((v) {
        modules!.add(Modules.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['employee_id'] = employeeId!;
    data['employee_name'] = employeeName!;
    if (modules != null) {
      data['modules'] = modules!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  @override
  bool filter(String query) {
    return employeeName!.toLowerCase().contains(query.toLowerCase());
  }
}

class Modules {
  String? moduleId;
  String? moduleName;
  String? averagegrade;
  String? note;
  String? perd;

  Modules({this.moduleId, this.moduleName, this.averagegrade, this.note, this.perd});

  Modules.fromJson(Map<String, dynamic> json) {
    moduleId = json['module_id'];
    moduleName = json['module_name'];
    averagegrade = json['average_grade'];
    note = json['note'];
    perd = json['per'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['module_id'] = moduleId!;
    data['module_name'] = moduleName!;
    data['average_grade'] = averagegrade!;
    data['note'] = note!;
    data['per'] = perd!;
    return data;
  }
}

////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////

class JobData {
  String? jobId;
  String? jobName;

  JobData({this.jobId, this.jobName});

  JobData.fromJson(Map<String, dynamic> json) {
    // Change here
    jobId = json['job_id']?.toString().trim(); // Handle potential nulls
    jobName = json['job_name']?.toString().trim(); // Handle potential nulls
  }

  Map<String, dynamic> toJson() {
    // And here
    final Map<String, dynamic> data = <String, dynamic>{};
    data['job_id'] = jobId;
    data['job_name'] = jobName;
    return data;
  }
}

class EmployesData {
  String? employeeId;
  String? employeeName;

  EmployesData({this.employeeId, this.employeeName});

  EmployesData.fromJson(Map<String, dynamic> json) {
    // Change here
    employeeId = json['employee_id']?.toString().trim(); // Handle potential nulls
    employeeName = json['employee_name']?.toString().trim(); // Handle potential nulls
  }

  Map<String, dynamic> toJson() {
    // And here
    final Map<String, dynamic> data = <String, dynamic>{};
    data['employee_id'] = employeeId;
    data['employee_name'] = employeeName;
    return data;
  }
}

class ModuleData {
  String? moduleId;
  String? moduleName;
  String? averageGrade;

  ModuleData({this.moduleId, this.moduleName, this.averageGrade});

  ModuleData.fromJson(Map<String, dynamic> json) {
    // Change here
    moduleId = json['module_id']?.toString().trim(); // Handle potential nulls
    moduleName = json['module_name']?.toString().trim(); // Handle potential nulls
    averageGrade = json['average_grade']?.toString().trim(); // Handle potential nulls
  }

  Map<String, dynamic> toJson() {
    // And here
    final Map<String, dynamic> data = <String, dynamic>{};
    data['module_id'] = moduleId;
    data['module_name'] = moduleName;
    data['average_grade'] = averageGrade;
    return data;
  }
}

class NoteData {
  String? employeeId;
  String? moduleId;
  String? note;
  String? per;

  NoteData({this.employeeId, this.moduleId, this.note});

  NoteData.fromJson(Map<String, dynamic> json) {
    // Change here
    employeeId = json['employee_id']?.toString().trim(); // Handle potential nulls
    moduleId = json['module_id']?.toString().trim(); // Handle potential nulls
    note = json['note']?.toString().trim(); // Handle potential nulls
    per = json['per']?.toString().trim(); // Handle potential nulls
  }

  Map<String, dynamic> toJson() {
    // And here
    final Map<String, dynamic> data = <String, dynamic>{};
    data['employee_id'] = employeeId;
    data['module_id'] = moduleId;
    data['note'] = note;
    data['per'] = per;
    return data;
  }
}
