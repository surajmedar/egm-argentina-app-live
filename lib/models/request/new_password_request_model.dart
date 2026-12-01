class NewPassReqModel {
  final int? userId;
  final String? password;
  final String? otp;

  NewPassReqModel({
    this.userId,
    this.password,
    this.otp,
  });

  factory NewPassReqModel.fromJson(Map<String, dynamic> data) =>
      _$NewPassReqModelFromJson(data);

  Map<String, dynamic> toJson() => _$NewPassReqModelToJson(this);
}

NewPassReqModel _$NewPassReqModelFromJson(Map<String, dynamic> json) =>
    NewPassReqModel(
      userId: json['UserId'] as int?,
      password: json['Password'] as String?,
      otp: json['Otp'] as String?,
    );

Map<String, dynamic> _$NewPassReqModelToJson(NewPassReqModel instance) =>
    <String, dynamic>{
      'UserId': instance.userId,
      'Password': instance.password,
      'Otp': instance.otp,
    };
