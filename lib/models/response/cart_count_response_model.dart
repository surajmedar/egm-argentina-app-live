class CartCountResponseModel {
  final int? id;
  final bool? result;
  final String? message;
  final String? errorMessage;
  final String? response;

  CartCountResponseModel(
      {this.id,
        this.result,
        this.message,
        this.errorMessage,
        this.response,
      });

  factory CartCountResponseModel.fromJson(Map<String, dynamic> data) =>
      _$cartCountResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$cartCountResponseModelToJson(this);
}

CartCountResponseModel _$cartCountResponseModelFromJson(Map<String, dynamic> json) =>
    CartCountResponseModel(
      id: json['id'] as int?,
      result: json['result'] as bool?,
      message: json['message'] as String?,
      errorMessage: json['errorMessage'] as String?,
      response: json['response'] as String?,
    );

Map<String, dynamic> _$cartCountResponseModelToJson(CartCountResponseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'result': instance.result,
      'isSuccess': instance.message,
      'errorMessage': instance.errorMessage,
      'response': instance.response,
    };