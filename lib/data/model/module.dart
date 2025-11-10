import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class Module {
  String moduleId;
  String moduleName;
  double averageGrade;
  double note;

  TextEditingController textController;
  FocusNode focusNode;
  RxString showError;

  RxBool isAdded = false.obs;
  RxBool isEdited = false.obs;
  RxBool isDeleted = false.obs;
  double? oldNote;

  Module({
    required this.moduleId,
    required this.moduleName,
    required this.averageGrade,
    required this.note,
    required this.textController,
    required this.focusNode,
    required this.oldNote,
    required this.showError,
    required this.isAdded,
    required this.isEdited,
    required this.isDeleted,
  });

  factory Module.fromJson(Map<String, dynamic> json) {
    double parsedNote = (json['note_value'] is num) ? (json['note_value'] as num).toDouble() : -1;

    return Module(
      moduleId: json['module_id'] ?? '',
      moduleName: json['module_name'] ?? '',
      averageGrade: (json['average_grade'] as num?)?.toDouble() ?? 0.0,
      note: parsedNote,
      oldNote: parsedNote,
      // if parsedNote is -1, set text to empty string else set to the note value and if the note is double, convert to string and if double has no decimal part, show as int
      textController: TextEditingController(
        text: parsedNote != -1 ? parsedNote.toStringAsFixed(parsedNote.truncateToDouble() == parsedNote ? 0 : 2) : '',
      ),
      focusNode: FocusNode(),
      showError: ''.obs,
      isAdded: false.obs,
      isEdited: false.obs,
      isDeleted: false.obs,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "module_id": moduleId,
      "module_name": moduleName,
      "average_grade": averageGrade,
      "note": note,
    };
  }
}
