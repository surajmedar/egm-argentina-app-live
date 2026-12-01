class CartDeleteAllRequestModel {
  final String? userId;

  CartDeleteAllRequestModel({this.userId});

  factory CartDeleteAllRequestModel.fromJson(Map<String, dynamic> data) =>
      _$CartDeleteAllRequestModelFromJson(data);

  Map<String, dynamic> toJson() => _$CartDeleteAllRequestModelToJson(this);
}

CartDeleteAllRequestModel _$CartDeleteAllRequestModelFromJson(
    Map<String, dynamic> json) =>
    CartDeleteAllRequestModel(
      userId: json['UserId'] as String?,
    );

Map<String, dynamic> _$CartDeleteAllRequestModelToJson(
    CartDeleteAllRequestModel instance) =>
    <String, dynamic>{
      'UserId': instance.userId,
    };