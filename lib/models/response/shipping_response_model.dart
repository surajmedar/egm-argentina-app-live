class ShippingResponseModel {
  final int? id;
  final String? message;
  final String? errorMessage;
  final bool? result;
  final List<ShippingList>? shippingtList;

  ShippingResponseModel({
    this.id,
    this.message,
    this.errorMessage,
    this.result,
    this.shippingtList,
  });

  factory ShippingResponseModel.fromJson(Map<String, dynamic> data) =>
      _$ShippingResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$ShippingResponseModelToJson(this);
}

ShippingResponseModel _$ShippingResponseModelFromJson(Map<String, dynamic> json) =>
    ShippingResponseModel(
      shippingtList: (json['list'] as List<dynamic>?)
          ?.map((e) => ShippingList.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: json['id'] as int?,
      message: json['message'] as String?,
      errorMessage: json['errorMessage'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$ShippingResponseModelToJson(ShippingResponseModel instance) =>
    <String, dynamic>{
      'list': instance.shippingtList?.map((e) => e.toJson()).toList(),
      'id': instance.id,
      'message': instance.message,
      'errorMessage': instance.errorMessage,
      'result': instance.result,
    };

class ShippingList {
  final int? id;
  final String? text;

  ShippingList(
      {
        this.id,
        this.text,
      });

  factory ShippingList.fromJson(Map<String, dynamic> data) =>
      _$AddListFromJson(data);

  Map<String, dynamic> toJson() => _$AddListToJson(this);
}

ShippingList _$AddListFromJson(Map<String, dynamic> json) =>
    ShippingList(
      id: json['id'] as int?,
      text: json['text'] as String?,
    );

Map<String, dynamic> _$AddListToJson(ShippingList instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
    };