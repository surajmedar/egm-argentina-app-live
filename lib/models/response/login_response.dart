
class LoginResponse {
  final BooleanModel? booleanModel;
  final String? errorMessage;
  final int? localeId;
  final String? message;

  LoginResponse(
      {this.booleanModel,
      this.errorMessage,
      this.localeId,
      this.message});

  factory LoginResponse.fromJson(Map<String, dynamic> data) =>
      _$LoginResponseFromJson(data);

  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);
}

LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) =>
    LoginResponse(
        booleanModel: json['booleanModel'] == null
            ? null
            : BooleanModel.fromJson(json['booleanModel'] as Map<String, dynamic>),
        errorMessage: json['errorMessage'] as String?,
        localeId: json['localeId'] as int?,
        message: json['message'] as String?,
    );

Map<String, dynamic> _$LoginResponseToJson(LoginResponse instance) =>
    <String, dynamic>{
      'booleanModel': instance.booleanModel,
      'errorMessage': instance.errorMessage,
      'localeId': instance.localeId,
      'message': instance.message,
    };


class BooleanModel {
  final bool? result;
  final bool? isSuccess;
  final String? successMessage;
  final String? errorMessage;
  final int? id;
  final String? message;

  BooleanModel(
      {this.result,
      this.isSuccess,
      this.successMessage,
      this.errorMessage,
      this.id,
      this.message,
   });

  factory BooleanModel.fromJson(Map<String, dynamic> data) =>
      _$BooleanModelFromJson(data);

  Map<String, dynamic> toJson() => _$BooleanModelToJson(this);
}

BooleanModel _$BooleanModelFromJson(Map<String, dynamic> json) =>
    BooleanModel(
      result: json['result'] as bool?,
      isSuccess: json['isSuccess'] as bool?,
      successMessage: json['successMessage'] as String?,
      errorMessage: json['errorMessage'] as String?,
      id: json['id'] as int?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$BooleanModelToJson(BooleanModel instance) =>
    <String, dynamic>{
      'result': instance.result,
      'isSuccess': instance.isSuccess,
      'successMessage': instance.successMessage,
      'errorMessage': instance.errorMessage,
      'id': instance.id,
      'message': instance.message,
    };

