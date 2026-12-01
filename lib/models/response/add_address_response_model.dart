
import 'package:egmfoundation/models/response/login_response.dart';

class AddAddressResponseModel {
  final BooleanModel? booleanModel;
  final bool? result;
  final String? message;

  AddAddressResponseModel(
      {this.booleanModel,
        this.result,
        this.message});

  factory AddAddressResponseModel.fromJson(Map<String, dynamic> data) =>
      _$AddAddressResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$AddAddressResponseModelToJson(this);
}

AddAddressResponseModel _$AddAddressResponseModelFromJson(Map<String, dynamic> json) =>
    AddAddressResponseModel(
      booleanModel: json['booleanModel'] == null
          ? null
          : BooleanModel.fromJson(json['booleanModel'] as Map<String, dynamic>),
      result: json['result'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$AddAddressResponseModelToJson(AddAddressResponseModel instance) =>
    <String, dynamic>{
      'booleanModel': instance.booleanModel,
      'result': instance.result,
      'message': instance.message,
    };
