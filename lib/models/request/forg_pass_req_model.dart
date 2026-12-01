class ForgetPassReqModel {
  final String? userName;

  ForgetPassReqModel({this.userName});

  factory ForgetPassReqModel.fromJson(Map<String, dynamic> data) =>
      _$ForgetPassReqModelFromJson(data);

  Map<String, dynamic> toJson() => _$ForgetPassReqModelToJson(this);
}

ForgetPassReqModel _$ForgetPassReqModelFromJson(
    Map<String, dynamic> json) =>
    ForgetPassReqModel(
      userName: json['UserName'] as String?,
    );

Map<String, dynamic> _$ForgetPassReqModelToJson(
    ForgetPassReqModel instance) =>
    <String, dynamic>{
      'UserName': instance.userName,
    };
