class CartDeleteRequestModel {
  final String? cartProductMappingId;

  CartDeleteRequestModel({this.cartProductMappingId});

  factory CartDeleteRequestModel.fromJson(Map<String, dynamic> data) =>
      _$CartDeleteRequestModelFromJson(data);

  Map<String, dynamic> toJson() => _$CartDeleteRequestModelToJson(this);
}

CartDeleteRequestModel _$CartDeleteRequestModelFromJson(
    Map<String, dynamic> json) =>
    CartDeleteRequestModel(
      cartProductMappingId: json['cartProductMappingId'] as String?,
    );

Map<String, dynamic> _$CartDeleteRequestModelToJson(
    CartDeleteRequestModel instance) =>
    <String, dynamic>{
      'cartProductMappingId': instance.cartProductMappingId,
    };
