class ProductDetailsResponseModel {
  final ProductModel? productModel;
  final bool? result;
  final String? message;

  ProductDetailsResponseModel(
      {this.productModel,
        this.result,
        this.message});

  factory ProductDetailsResponseModel.fromJson(Map<String, dynamic> data) =>
      _$ProductDetailResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$ProductDetailResponseModelToJson(this);
}

ProductDetailsResponseModel _$ProductDetailResponseModelFromJson(Map<String, dynamic> json) =>
    ProductDetailsResponseModel(
      productModel: json['productModel'] == null
          ? null
          : ProductModel.fromJson(json['productModel'] as Map<String, dynamic>),
      result: json['result'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ProductDetailResponseModelToJson(ProductDetailsResponseModel instance) =>
    <String, dynamic>{
      'productModel': instance.productModel,
      'result': instance.result,
      'message': instance.message,
    };


class ProductModel {
  final int? productId;
  final String? productName;
  final int? categoryId;
  final String? categoryName;
  final String? productCode;
  final String? shortDescription;
  final String? longDescription;
  final double? purchasePrice;
  final double? mrpPrice;
  final double? salePrice;
  final int? displayNumber;
  final bool? isActive;
  final bool? isOnlyChildProduct;
  final int? outOfStockOptionId;
  final bool? isAddedInWishList;
  final bool? isProductPurchased;
  final int? productTypeId;
  final String? inAppPurchaseProductCode;

  ProductModel({
    this.productId, this.productName, this.categoryId, this.categoryName,
    this.productCode, this.shortDescription, this.longDescription,
    this.purchasePrice, this.mrpPrice, this.salePrice, this.displayNumber,
    this.isActive, this.isOnlyChildProduct,
    this.outOfStockOptionId,this.isAddedInWishList, this.isProductPurchased,
    this.productTypeId,this.inAppPurchaseProductCode
});

  factory ProductModel.fromJson(Map<String, dynamic> data) =>
      _$ProductModelFromJson(data);

  Map<String, dynamic> toJson() => _$ProductModelToJson(this);
}

ProductModel _$ProductModelFromJson(Map<String, dynamic> json) =>
    ProductModel(
      productId: json['productId'] as int?,
      productName: json['productName'] as String?,
      categoryId: json['categoryId'] as int?,
      categoryName: json['categoryName'] as String?,
      productCode: json['productCode'] as String?,
      shortDescription: json['shortDescription'] as String?,
      longDescription: json['longDescription'] as String?,
      purchasePrice: json['purchasePrice'] as double?,
      mrpPrice: json['mrpPrice'] as double?,
      salePrice: json['salePrice'] as double?,
      displayNumber: json['displayNumber'] as int?,
      isActive: json['isActive'] as bool?,
      isOnlyChildProduct: json['isOnlyChildProduct'] as bool?,
      outOfStockOptionId: json['outOfStockOptionId'] as int?,
      isAddedInWishList: json['isAddedInWishList'] as bool?,
      isProductPurchased: json['isProductPurchased'] as bool?,
      productTypeId: json['productTypeId'] as int?,
      inAppPurchaseProductCode: json['inAppPurchaseProductCode'] as String?,
    );

Map<String, dynamic> _$ProductModelToJson(ProductModel instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'productName': instance.productName,
      'categoryId': instance.categoryId,
      'categoryName': instance.categoryName,
      'productCode': instance.productCode,
      'shortDescription': instance.shortDescription,
      'longDescription': instance.longDescription,
      'purchasePrice': instance.purchasePrice,
      'mrpPrice': instance.mrpPrice,
      'salePrice': instance.salePrice,
      'displayNumber': instance.displayNumber,
      'isActive': instance.isActive,
      'isOnlyChildProduct': instance.isOnlyChildProduct,
      'outOfStockOptionId': instance.outOfStockOptionId,
      'isAddedInWishList': instance.isAddedInWishList,
      'isProductPurchased': instance.isProductPurchased,
      'productTypeId': instance.productTypeId,
      'inAppPurchaseProductCode': instance.inAppPurchaseProductCode,
    };

