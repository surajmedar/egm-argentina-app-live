
import 'package:egmfoundation/models/response/login_response.dart';

class CartDeleteResponseModel {
  final BooleanModel? booleanModel;
  final bool? result;
  final String? message;

  CartDeleteResponseModel(
      {this.booleanModel,
        this.result,
        this.message});

  factory CartDeleteResponseModel.fromJson(Map<String, dynamic> data) =>
      _$CartDeleteResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$CartDeleteResponseModelToJson(this);
}

CartDeleteResponseModel _$CartDeleteResponseModelFromJson(Map<String, dynamic> json) =>
    CartDeleteResponseModel(
      booleanModel: json['booleanModel'] == null
          ? null
          : BooleanModel.fromJson(json['booleanModel'] as Map<String, dynamic>),
      result: json['result'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$CartDeleteResponseModelToJson(CartDeleteResponseModel instance) =>
    <String, dynamic>{
      'booleanModel': instance.booleanModel,
      'result': instance.result,
      'message': instance.message,
    };
