class PaymentSelectResponseModel {
  final int? id;
  final String? message;
  final String? errorMessage;
  final bool? result;
  final List<PaymentList>? paymentList;

  PaymentSelectResponseModel({
    this.id,
    this.message,
    this.errorMessage,
    this.result,
    this.paymentList,
  });

  factory PaymentSelectResponseModel.fromJson(Map<String, dynamic> data) =>
      _$PaymentSelectResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$PaymentSelectResponseModelToJson(this);
}

PaymentSelectResponseModel _$PaymentSelectResponseModelFromJson(Map<String, dynamic> json) =>
    PaymentSelectResponseModel(
      paymentList: (json['list'] as List<dynamic>?)
          ?.map((e) => PaymentList.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: json['id'] as int?,
      message: json['message'] as String?,
      errorMessage: json['errorMessage'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$PaymentSelectResponseModelToJson(PaymentSelectResponseModel instance) =>
    <String, dynamic>{
      'list': instance.paymentList?.map((e) => e.toJson()).toList(),
      'id': instance.id,
      'message': instance.message,
      'errorMessage': instance.errorMessage,
      'result': instance.result,
    };

class PaymentList {
  final int? id;
  final String? text;

  PaymentList(
      {
        this.id,
        this.text,
      });

  factory PaymentList.fromJson(Map<String, dynamic> data) =>
      _$AddListFromJson(data);

  Map<String, dynamic> toJson() => _$AddListToJson(this);
}

PaymentList _$AddListFromJson(Map<String, dynamic> json) =>
    PaymentList(
      id: json['id'] as int?,
      text: json['text'] as String?,
    );

Map<String, dynamic> _$AddListToJson(PaymentList instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
    };