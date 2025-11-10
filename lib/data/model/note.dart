class Note {
  String? employeeId;
  String? moduleId;
  String? note;
  String? per;

  Note({this.employeeId, this.moduleId, this.note, this.per});

  Note.fromJson(Map<String, dynamic> json) {
    employeeId = json['employee_id'];
    moduleId = json['module_id'];
    note = json['note'];
    per = json['per'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['employee_id'] = employeeId;
    data['module_id'] = moduleId;
    data['note'] = note;
    data['per'] = per;
    return data;
  }
}
