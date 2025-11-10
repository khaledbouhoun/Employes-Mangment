class ModelTest {
  String? elvNo;
  String? elvNom;
  String? elvPrenom;

  ModelTest({this.elvNo, this.elvNom, this.elvPrenom});

  ModelTest.fromJson(Map<String, dynamic> json) {
    elvNo = json['ElvNo'];
    elvNom = json['ElvNom'];
    elvPrenom = json['ElvPrenom'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ElvNo'] = elvNo;
    data['ElvNom'] = elvNom;
    data['ElvPrenom'] = elvPrenom;
    return data;
  }
}
