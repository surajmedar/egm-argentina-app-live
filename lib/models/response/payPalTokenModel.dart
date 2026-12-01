class PaypalTokenModel {
  PaypalToken? paypalToken;

  PaypalTokenModel(
      {this.paypalToken});

  PaypalTokenModel.fromJson(Map<String, dynamic> json) {
    paypalToken = json['paypalToken'] != null
        ? PaypalToken.fromJson(json['paypalToken'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (paypalToken != null) {
      data['paypalToken'] = paypalToken!.toJson();
    }
    return data;
  }
}

class PaypalToken {
  String? accessToken;
  int? id;
  String? message;
  int? statusId;
  String? statusName;

  PaypalToken(
      {this.accessToken,
        this.statusId,
        this.statusName});

  PaypalToken.fromJson(Map<String, dynamic> json) {
    accessToken = json['access_Token'];
    id = json['id'];
    message = json['message'];
    statusId = json['statusId'];
    statusName = json['statusName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['access_Token'] = accessToken;
    data['id'] = id;
    data['message'] = message;
    data['statusId'] = statusId;
    data['statusName'] = statusName;
    return data;
  }
}
