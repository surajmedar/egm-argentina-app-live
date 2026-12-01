class CartProductQuantityRequestModel {
  final int? cartProductMappingId;
  final int? userId;
  final int? productId;
  final int? quantity;

  CartProductQuantityRequestModel({
    this.cartProductMappingId,
    this.userId,
    this.productId,
    this.quantity,
  });

  factory CartProductQuantityRequestModel.fromJson(Map<String, dynamic> data) =>
      _$CartProductQuantityRequestModelFromJson(data);

  Map<String, dynamic> toJson() => _$CartProductQuantityRequestModelToJson(this);
}

CartProductQuantityRequestModel _$CartProductQuantityRequestModelFromJson(
    Map<String, dynamic> json) =>
    CartProductQuantityRequestModel(
      cartProductMappingId: json['CartProductMappingId'] as int?,
      userId: json['UserId'] as int?,
      productId: json['ProductId'] as int?,
      quantity: json['Quantity'] as int?,
    );

Map<String, dynamic> _$CartProductQuantityRequestModelToJson(
    CartProductQuantityRequestModel instance) =>
    <String, dynamic>{
      'CartProductMappingId': instance.cartProductMappingId,
      'UserId': instance.userId,
      'ProductId': instance.productId,
      'Quantity': instance.quantity,
    };