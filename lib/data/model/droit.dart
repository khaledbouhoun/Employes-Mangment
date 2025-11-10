class Droit {
  List<String>? droits;

  Droit({this.droits});

  Droit.fromJson(Map<String, dynamic> json) {
    droits = json['droits'] != null ? List<String>.from(json['droits']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['droits'] = droits;
    return data;
  }
}
