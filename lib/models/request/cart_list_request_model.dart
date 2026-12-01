
class CartListRequestModel {
  final String? userId;
  CartListRequestModel({this.userId,});

  factory CartListRequestModel.fromJson(Map<String, dynamic> data) =>
      _$CartListRequestModelFromJson(data);

  Map<String, dynamic> toJson() => _$CartListRequestModelToJson(this);
}

CartListRequestModel _$CartListRequestModelFromJson(
    Map<String, dynamic> json) =>
    CartListRequestModel(
      userId: json['UserId'] as String?,
    );

Map<String, dynamic> _$CartListRequestModelToJson(
    CartListRequestModel instance) =>
    <String, dynamic>{
      'UserId': instance.userId,
    };
