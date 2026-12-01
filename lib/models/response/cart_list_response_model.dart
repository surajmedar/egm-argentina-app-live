class CartListResponseModel {
  final CartModel? cartModel;
  final String? errorMessage;
  final String? message;
  final bool? result;

  CartListResponseModel(
      {
        this.cartModel,
        this.errorMessage,
        this.message,
        this.result
      });

  factory CartListResponseModel.fromJson(Map<String, dynamic> data) =>
      _$CartListResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$CartListResponseModelToJson(this);
}

CartListResponseModel _$CartListResponseModelFromJson(Map<String, dynamic> json) =>
    CartListResponseModel(
      cartModel: json['cartModel'] == null
          ? null
          : CartModel.fromJson(json['cartModel'] as Map<String, dynamic>),
      errorMessage: json['errorMessage'] as String?,
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$CartListResponseModelToJson(CartListResponseModel instance) =>
    <String, dynamic>{
      'cartModel': instance.cartModel,
      'errorMessage': instance.errorMessage,
      'message': instance.message,
      'result': instance.result,
    };

class CartModel {
  final int? userCartId;
  final double? totalProductPrice;
  final double? totalTaxPrice;
  final double? totalShippingPrice;
  final double? orderDiscountPrice;
  final double? totalMrpProductPrice;
  final double? totalOrderPrice;
  final double? totalSalesProductPrice;
  final double? totalDiscountPrice;
  final List<CartProductList>? cartProductList;

  CartModel({
  this.userCartId,
    this.totalProductPrice,
    this.totalTaxPrice,
  this.totalShippingPrice,
    this.orderDiscountPrice,
  this.totalMrpProductPrice,
    this.totalOrderPrice,
    this.totalSalesProductPrice,
    this.totalDiscountPrice,
    this.cartProductList,
  });

  factory CartModel.fromJson(Map<String, dynamic> data) =>
      _$CartModelFromJson(data);

  Map<String, dynamic> toJson() => _$CartModelToJson(this);
}

CartModel _$CartModelFromJson(Map<String, dynamic> json) =>
    CartModel(
      cartProductList: (json['cartProductList'] as List<dynamic>?)
          ?.map((e) => CartProductList.fromJson(e as Map<String, dynamic>))
          .toList(),
      userCartId: json['userCartId'] as int?,
      totalProductPrice: json['totalProductPrice'] as double?,
      totalTaxPrice: json['totalTaxPrice'] as double?,
      totalShippingPrice: json['totalShippingPrice'] as double?,
      orderDiscountPrice: json['orderDiscountPrice'] as double?,
      totalMrpProductPrice: json['totalMrpProductPrice'] as double?,
      totalOrderPrice: json['totalOrderPrice'] as double?,
      totalSalesProductPrice: json['totalSalesProductPrice'] as double?,
      totalDiscountPrice: json['totalDiscountPrice'] as double?,
    );

Map<String, dynamic> _$CartModelToJson(CartModel instance) =>
    <String, dynamic>{
      'cartProductList': instance.cartProductList?.map((e) => e.toJson()).toList(),
      'userCartId': instance.userCartId,
      'totalProductPrice': instance.totalProductPrice,
      'totalTaxPrice': instance.totalTaxPrice,
      'totalShippingPrice': instance.totalShippingPrice,
      'orderDiscountPrice': instance.orderDiscountPrice,
      'totalMrpProductPrice': instance.totalMrpProductPrice,
      'totalOrderPrice': instance.totalOrderPrice,
      'totalSalesProductPrice': instance.totalSalesProductPrice,
      'totalDiscountPrice': instance.totalDiscountPrice,
    };

class CartProductList {
  final int? cartProductMappingId;
  final int? userCartId;
  final int? productId;
  final String? productName;
  final String? productCode;
  final String? productImage;
  int? quantity;
  final double? mrpPrice;
  final double? salePrice;
  final double? taxPrice;
  final double? shippingPrice;
  final double? discountPrice;
  final int? unitId;
  final double? productPrice;
  final double? totalPrice;
  final int? productTypeId;

  CartProductList(
   {
     this.cartProductMappingId, this.userCartId, this.productId,
     this.productName, this.productCode, this.productImage,
     this.quantity, this.mrpPrice, this.salePrice, this.taxPrice,
     this.shippingPrice,
     this.discountPrice,
     this.unitId,
     this.productPrice,
     this.totalPrice,
     this.productTypeId,
   });

  factory CartProductList.fromJson(Map<String, dynamic> data) =>
      _$CartProductListFromJson(data);

  Map<String, dynamic> toJson() => _$CartProductListToJson(this);
}

CartProductList _$CartProductListFromJson(Map<String, dynamic> json) =>
    CartProductList(
      cartProductMappingId: json['cartProductMappingId'] as int?,
      userCartId: json['userCartId'] as int?,
      productId: json['productId'] as int?,
      productName: json['productName'] as String?,
      productCode: json['productCode'] as String?,
      productImage: json['productImage'] as String?,
      quantity: json['quantity'] as int?,
      mrpPrice: json['mrpPrice'] as double?,
      salePrice: json['salePrice'] as double?,
      taxPrice: json['taxPrice'] as double?,
      shippingPrice: json['shippingPrice'] as double?,
      discountPrice: json['discountPrice'] as double?,
      unitId: json['unitId'] as int?,
      productPrice: json['productPrice'] as double?,
      totalPrice: json['totalPrice'] as double?,
      productTypeId: json['productTypeId'] as int?,
    );

Map<String, dynamic> _$CartProductListToJson(CartProductList instance) =>
    <String, dynamic>{
      'cartProductMappingId': instance.cartProductMappingId,
      'userCartId': instance.userCartId,
      'productId': instance.productId,
      'productName': instance.productName,
      'productCode': instance.productCode,
      'productImage': instance.productImage,
      'quantity': instance.quantity,
      'mrpPrice': instance.mrpPrice,
      'salePrice': instance.salePrice,
      'taxPrice': instance.taxPrice,
      'shippingPrice': instance.shippingPrice,
      'discountPrice': instance.discountPrice,
      'unitId': instance.unitId,
      'productPrice': instance.productPrice,
      'totalPrice': instance.totalPrice,
      'productTypeId': instance.productTypeId,
    };