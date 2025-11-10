class Period {
  String? periodId;
  String? periodName;
  String? isClosed;

  Period({this.periodId, this.periodName, this.isClosed});

  Period.fromJson(Map<String, dynamic> json) {
    periodId = json['period_id'];
    periodName = json['period_name'];
    isClosed = json['is_closed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['period_id'] = periodId;
    data['period_name'] = periodName;
    data['is_closed'] = isClosed;
    return data;
  }
}
