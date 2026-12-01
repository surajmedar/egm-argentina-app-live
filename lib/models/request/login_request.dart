class LoginRequest {
  final String? userName;
  final String? password;

  LoginRequest({this.userName, this.password});

  factory LoginRequest.fromJson(Map<String, dynamic> data) =>
      _$LoginRequestFromJson(data);

  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}

LoginRequest _$LoginRequestFromJson(
    Map<String, dynamic> json) =>
    LoginRequest(
      userName: json['UserName'] as String?,
      password: json['Password'] as String?,
    );

Map<String, dynamic> _$LoginRequestToJson(
    LoginRequest instance) =>
    <String, dynamic>{
      'UserName': instance.userName,
      'Password': instance.password,
    };
