class TokenModel {
  AppTokenByPk? appTokenByPk;

  TokenModel({this.appTokenByPk});

  TokenModel.fromJson(Map<String, dynamic> json) {
    appTokenByPk = json['app_token_by_pk'] != null
        ? new AppTokenByPk.fromJson(json['app_token_by_pk'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.appTokenByPk != null) {
      data['app_token_by_pk'] = this.appTokenByPk!.toJson();
    }
    return data;
  }
}

class AppTokenByPk {
  String? email;
  int? id;
  String? username;
  String? userpat;

  AppTokenByPk({this.email, this.id, this.username, this.userpat});

  AppTokenByPk.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    id = json['id'];
    username = json['username'];
    userpat = json['userpat'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['email'] = this.email;
    data['id'] = this.id;
    data['username'] = this.username;
    data['userpat'] = this.userpat;
    return data;
  }
}
