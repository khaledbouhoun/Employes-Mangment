class User {
  String? userId;
  String? userName;
  String? userPass;
  String? usernom;
  String? userprenom;

  User({this.userId, this.userName, this.userPass});

  User.fromJson(Map<String, dynamic> json) {
    userId = json['UsrNo'];

    usernom = json['USRNOM'];
    userprenom = json['USRPRENOM'];
    userName = json['USRLOGIN'];
    userPass = json['UsrPassw'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['UsrNo'] = userId;
    data['USRNOM'] = usernom;
    data['USRPRENOM'] = userprenom;
    data['USRLOGIN'] = userName;
    data['UsrPassw'] = userPass;
    return data;
  }
}
