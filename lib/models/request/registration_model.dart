class RegistrationRequest {
  final String? fName;
  final String? lName;
  final String? userName;
  final String? email;
  final String? password;
  final int? approvalId;
  final bool? isPasswordChangeRequired;
  final int? roleId;
  final int? defaultLocaleId;

  RegistrationRequest(
      {this.fName,
      this.lName,
      this.userName,
      this.email,
      this.password,
      this.approvalId,
      this.isPasswordChangeRequired,
      this.roleId,
      this.defaultLocaleId});

  factory RegistrationRequest.fromJson(Map<String, dynamic> data) =>
      _$RegistrationRequestFromJson(data);

  Map<String, dynamic> toJson() => _$RegistrationRequestToJson(this);
}

RegistrationRequest _$RegistrationRequestFromJson(
    Map<String, dynamic> json) =>
    RegistrationRequest(
      fName: json['FName'] as String?,
      lName: json['LName'] as String?,
      userName: json['UserName'] as String?,
      email: json['Email'] as String?,
      password: json['Password'] as String?,
      approvalId: json['ApprovalId'] as int?,
      isPasswordChangeRequired: json['IsPasswordChangeRequired'] as bool?,
      roleId: json['RoleId'] as int?,
      defaultLocaleId: json['DefaultLocaleId'] as int?,
    );

Map<String, dynamic> _$RegistrationRequestToJson(
    RegistrationRequest instance) =>
    <String, dynamic>{
      'FName': instance.fName,
      'LName': instance.lName,
      'UserName': instance.userName,
      'Email': instance.email,
      'Password': instance.password,
      'ApprovalId': instance.approvalId,
      'IsPasswordChangeRequired': instance.isPasswordChangeRequired,
      'RoleId': instance.roleId,
      'DefaultLocaleId': instance.defaultLocaleId,
    };

