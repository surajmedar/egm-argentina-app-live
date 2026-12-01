class ResetPasswordRequestModel {
  final int? userId;
  final String? existingPassword;
  final String? newPassword;
  final String? retypePassword;

  ResetPasswordRequestModel({
    this.userId,
    this.existingPassword,
    this.newPassword,
    this.retypePassword,
  });

  factory ResetPasswordRequestModel.fromJson(Map<String, dynamic> data) =>
      _$ResetPasswordRequestModelFromJson(data);

  Map<String, dynamic> toJson() => _$ResetPasswordRequestModelToJson(this);
}

ResetPasswordRequestModel _$ResetPasswordRequestModelFromJson(
    Map<String, dynamic> json) =>
    ResetPasswordRequestModel(
      userId: json['UserId'] as int?,
      existingPassword: json['ExistingPassword'] as String?,
      newPassword: json['NewPassword'] as String?,
      retypePassword: json['RetypePassword'] as String?,
    );

Map<String, dynamic> _$ResetPasswordRequestModelToJson(
    ResetPasswordRequestModel instance) =>
    <String, dynamic>{
      'UserId': instance.userId,
      'ExistingPassword': instance.existingPassword,
      'NewPassword': instance.newPassword,
      'RetypePassword': instance.retypePassword,
    };