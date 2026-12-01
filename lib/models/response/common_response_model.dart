class CommonResponseModel {
  final BooleanModel? booleanModel;
  final bool? result;
  final String? message;

  CommonResponseModel(
      {this.booleanModel,
        this.result,
        this.message});

  factory CommonResponseModel.fromJson(Map<String, dynamic> data) =>
      _$CommonResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$CommonResponseModelToJson(this);
}

CommonResponseModel _$CommonResponseModelFromJson(Map<String, dynamic> json) =>
    CommonResponseModel(
      booleanModel: json['booleanModel'] == null
          ? null
          : BooleanModel.fromJson(json['booleanModel'] as Map<String, dynamic>),
      result: json['result'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$CommonResponseModelToJson(CommonResponseModel instance) =>
    <String, dynamic>{
      'booleanModel': instance.booleanModel,
      'result': instance.result,
      'message': instance.message,
    };


class BooleanModel {
  final bool? result;
  final String? errorMessage;

  BooleanModel(
      {
        this.result,
        this.errorMessage,
      });

  factory BooleanModel.fromJson(Map<String, dynamic> data) =>
      _$BooleanModelFromJson(data);

  Map<String, dynamic> toJson() => _$BooleanModelToJson(this);
}

BooleanModel _$BooleanModelFromJson(Map<String, dynamic> json) =>
    BooleanModel(
      result: json['result'] as bool?,
      errorMessage: json['errorMessage'] as String?,
    );

Map<String, dynamic> _$BooleanModelToJson(BooleanModel instance) =>
    <String, dynamic>{
      'result': instance.result,
      'errorMessage': instance.errorMessage,
    };
