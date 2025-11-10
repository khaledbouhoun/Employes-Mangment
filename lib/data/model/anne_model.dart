import 'package:tqyim_app/data/model/job_model.dart';

class AnneModel {
  String? aNENO;
  String? aNEDEB;
  String? aNEFIN;

  AnneModel({this.aNENO, this.aNEDEB, this.aNEFIN});

  AnneModel.fromJson(Map<String, dynamic> json) {
    aNENO = json['ANENO'];
    aNEDEB = json['ANEDEB'];
    aNEFIN = json['ANEFIN'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ANENO'] = aNENO;
    data['ANEDEB'] = aNEDEB;
    data['ANEFIN'] = aNEFIN;
    return data;
  }
}

class PerModel {
  String? aNPPER;
  String? pERNOM;
  String? aNPCLOSE;
  List<Modules>? modules;

  PerModel({this.aNPPER, this.pERNOM, this.aNPCLOSE, this.modules});

  PerModel.fromJson(Map<String, dynamic> json) {
    aNPPER = json['ANPPER'];
    pERNOM = json['PERNOM'];
    aNPCLOSE = json['ANPCLOSE'];
    if (json['modules'] == 'modules') {
      modules = <Modules>[];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ANPPER'] = aNPPER;
    data['PERNOM'] = pERNOM;
    data['ANPCLOSE'] = aNPCLOSE;
    if (modules != null) {
      data['modules'] = modules!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
