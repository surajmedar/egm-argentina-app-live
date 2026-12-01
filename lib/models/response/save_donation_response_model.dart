import 'package:egmfoundation/models/response/login_response.dart';

class SaveDonationResponseModel {
  final BooleanModel? booleanModel;
  final String? errorCode;
  final String? errorMessage;
  final String? message;

  SaveDonationResponseModel(
      {this.booleanModel,
        this.errorCode,
        this.errorMessage,
        this.message});

  factory SaveDonationResponseModel.fromJson(Map<String, dynamic> data) =>
      _$SaveDonationResponseFromJson(data);

  Map<String, dynamic> toJson() => _$SaveDonationResponseToJson(this);
}

SaveDonationResponseModel _$SaveDonationResponseFromJson(Map<String, dynamic> json) =>
    SaveDonationResponseModel(
      booleanModel: json['booleanModel'] == null
          ? null
          : BooleanModel.fromJson(json['booleanModel'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String?,
      errorMessage: json['errorMessage'] as String?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$SaveDonationResponseToJson(SaveDonationResponseModel instance) =>
    <String, dynamic>{
      'booleanModel': instance.booleanModel,
      'errorCode': instance.errorCode,
      'errorMessage': instance.errorMessage,
      'message': instance.message,
    };


