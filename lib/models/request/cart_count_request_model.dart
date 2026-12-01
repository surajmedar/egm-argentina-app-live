class CartCountRequestModel {
  final String? userId;

  CartCountRequestModel({this.userId});

  factory CartCountRequestModel.fromJson(Map<String, dynamic> data) =>
      _$CartDeleteRequestModelFromJson(data);

  Map<String, dynamic> toJson() => _$CartDeleteRequestModelToJson(this);
}

CartCountRequestModel _$CartDeleteRequestModelFromJson(
    Map<String, dynamic> json) =>
    CartCountRequestModel(
      userId: json['userId'] as String?,
    );

Map<String, dynamic> _$CartDeleteRequestModelToJson(
    CartCountRequestModel instance) =>
    <String, dynamic>{
      'userId': instance.userId,
    };
