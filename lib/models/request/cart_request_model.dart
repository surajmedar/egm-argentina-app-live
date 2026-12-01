class CartRequestModel {
final String? userId;
final String? productId;
final String? quantity;

CartRequestModel({this.userId, this.productId,  this.quantity});

factory CartRequestModel.fromJson(Map<String, dynamic> data) =>
_$CartRequestModelFromJson(data);

Map<String, dynamic> toJson() => _$CartRequestModelToJson(this);
}

CartRequestModel _$CartRequestModelFromJson(
Map<String, dynamic> json) =>
    CartRequestModel(
userId: json['UserId'] as String?,
productId: json['ProductId'] as String?,
quantity: json['Quantity'] as String?,
);

Map<String, dynamic> _$CartRequestModelToJson(
    CartRequestModel instance) =>
<String, dynamic>{
'UserId': instance.userId,
'ProductId': instance.productId,
'Quantity': instance.quantity,
};
