class WishListRequestModel {
  final int? userId;
  final int? productId;

  WishListRequestModel({
    this.userId,
    this.productId
  });

  factory WishListRequestModel.fromJson(Map<String, dynamic> data) =>
      _$WishListRequestModelFromJson(data);

  Map<String, dynamic> toJson() => _$WishListRequestModelToJson(this);
}

WishListRequestModel _$WishListRequestModelFromJson(
    Map<String, dynamic> json) =>
    WishListRequestModel(
      userId: json['UserId'] as int?,
      productId: json['ProductId'] as int?,
    );

Map<String, dynamic> _$WishListRequestModelToJson(
    WishListRequestModel instance) =>
    <String, dynamic>{
      'UserId': instance.userId,
      'ProductId': instance.productId,
    };