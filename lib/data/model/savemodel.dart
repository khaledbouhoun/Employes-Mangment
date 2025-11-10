class SaveModule {
  String? user;
  String? jobId;
  String? employeeId;
  String? moduleId;
  String? note;
  String? insertorupdate;

  SaveModule({this.user, this.jobId, this.employeeId, this.moduleId, this.note, this.insertorupdate});

  SaveModule.fromJson(Map<String, dynamic> json) {
    user = json['user'];
    jobId = json['job_id'];
    employeeId = json['employee_id'];
    moduleId = json['module_id'];
    note = json['note'];
    insertorupdate = json['insertorupdate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user'] = user;
    data['job_id'] = jobId;
    data['employee_id'] = employeeId;
    data['module_id'] = moduleId;
    data['note'] = note;
    data['insertorupdate'] = insertorupdate;
    return data;
  }
}
