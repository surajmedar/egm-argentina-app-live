class ProductResponseModel {
  final ProductListModel? productListModel;
  final String? errorMessage;
  final String? message;
  final bool? result;

  ProductResponseModel(
      {
        this.productListModel,
        this.errorMessage,
        this.message,
        this.result
      });

  factory ProductResponseModel.fromJson(Map<String, dynamic> data) =>
      _$ProductResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$ProductResponseModelToJson(this);
}

ProductResponseModel _$ProductResponseModelFromJson(Map<String, dynamic> json) =>
    ProductResponseModel(
      productListModel: json['productListModel'] == null
          ? null
          : ProductListModel.fromJson(json['productListModel'] as Map<String, dynamic>),
      errorMessage: json['errorMessage'] as String?,
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$ProductResponseModelToJson(ProductResponseModel instance) =>
    <String, dynamic>{
      'productListModel': instance.productListModel,
      'errorMessage': instance.errorMessage,
      'message': instance.message,
      'result': instance.result,
    };

class ProductListModel {
  final List<ProductList>? productList;
  ProductListModel({this.productList});

  factory ProductListModel.fromJson(Map<String, dynamic> data) =>
      _$ProductListModelFromJson(data);

  Map<String, dynamic> toJson() => _$ProductListModelToJson(this);
}

ProductListModel _$ProductListModelFromJson(Map<String, dynamic> json) =>
    ProductListModel(
      productList: (json['productList'] as List<dynamic>?)
          ?.map((e) => ProductList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProductListModelToJson(ProductListModel instance) =>
    <String, dynamic>{
      'sliderBanners': instance.productList?.map((e) => e.toJson()).toList(),
    };

class ProductList {
  final int? productId;
  final String? productName;
  final int? attributeId;
  final String? attributeName;
  final int? categoryId;
  final String? categoryName;
  final String? productCode;
  final int? productTypeId;
  final double? purchasePrice;
  final double? mrpPrice;
  final double? salePrice;
  final int? displayNumber;
  final bool? isActive;
  final int? mediaId;
  final String? mimeTypeName;
  final String? mediaDisplayName;
  final String? mediaUniqueName;
  final int? mediaSize;
  final String? mediaPath;
  bool? isAddedInWishList;
  final List<ContentList>? contentList;

  ProductList({
    this.productId, this.productName, this.attributeId,
    this.attributeName, this.categoryId, this.categoryName, this.productCode,
    this.productTypeId, this.purchasePrice, this.mrpPrice,
    this.salePrice, this.displayNumber, this.isActive,
    this.mediaId,
    this.mimeTypeName, this.mediaDisplayName,
    this.mediaUniqueName, this.mediaSize, this.mediaPath,this.isAddedInWishList,this.contentList,
});

  factory ProductList.fromJson(Map<String, dynamic> data) =>
      _$ProductListFromJson(data);

  Map<String, dynamic> toJson() => _$ProductListToJson(this);
}

ProductList _$ProductListFromJson(Map<String, dynamic> json) =>
    ProductList(
      productId: json['productId'] as int?,
      productName: json['productName'] as String?,
      attributeId: json['attributeId'] as int?,
      attributeName: json['attributeName'] as String?,
      categoryId: json['categoryId'] as int?,
      categoryName: json['categoryName'] as String?,
      productCode: json['productCode'] as String?,
      productTypeId: json['productTypeId'] as int?,
      purchasePrice: json['purchasePrice'] as double?,
      mrpPrice: json['mrpPrice'] as double?,
      salePrice: json['salePrice'] as double?,
      displayNumber: json['displayNumber'] as int?,
      isActive: json['isActive'] as bool?,
      mediaId: json['mediaId'] as int?,
      mimeTypeName: json['mimeTypeName'] as String?,
      mediaDisplayName: json['mediaDisplayName'] as String?,
      mediaUniqueName: json['mediaUniqueName'] as String?,
      mediaSize: json['mediaSize'] as int?,
      mediaPath: json['mediaPath'] as String?,
      isAddedInWishList: json['isAddedInWishList'] as bool?,
      contentList: (json['contentList'] as List<dynamic>?)
          ?.map((e) => ContentList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProductListToJson(ProductList instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'productName': instance.productName,
      'attributeId': instance.attributeId,
      'attributeName': instance.attributeName,
      'categoryId': instance.categoryId,
      'categoryName': instance.categoryName,
      'productCode': instance.productCode,
      'productTypeId': instance.productTypeId,
      'purchasePrice': instance.purchasePrice,
      'mrpPrice': instance.mrpPrice,
      'salePrice': instance.salePrice,
      'displayNumber': instance.displayNumber,
      'isActive': instance.isActive,
      'mediaId': instance.mediaId,
      'mimeTypeName': instance.mimeTypeName,
      'mediaDisplayName': instance.mediaDisplayName,
      'mediaUniqueName': instance.mediaUniqueName,
      'mediaSize': instance.mediaSize,
      'mediaPath': instance.mediaPath,
      'isAddedInWishList': instance.isAddedInWishList,
      'contentList': instance.contentList?.map((e) => e.toJson()).toList(),
    };

class ContentList {
  final int? productId;
  final String? digitalContentTypeName;
  final String? contentName;
  final String? contentDescription;
  final bool? allowDownload;
  final String? mediaUniqueName;
  final String? mediaPath;
  final String? mimeTypeName;

  ContentList({
    this.productId,
    this.digitalContentTypeName,
    this.contentName,
    this.contentDescription,
    this.allowDownload,
    this.mediaUniqueName,
    this.mediaPath,
    this.mimeTypeName,
  });

  factory ContentList.fromJson(Map<String, dynamic> data) =>
      _$ContentListFromJson(data);

  Map<String, dynamic> toJson() => _$ContentListToJson(this);
}

ContentList _$ContentListFromJson(Map<String, dynamic> json) =>
    ContentList(
      productId: json['productId'] as int?,
      digitalContentTypeName: json['digitalContentTypeName'] as String?,
      contentName: json['contentName'] as String?,
      contentDescription: json['contentDescription'] as String?,
      allowDownload: json['allowDownload'] as bool?,
      mediaUniqueName: json['mediaUniqueName'] as String?,
      mediaPath: json['mediaPath'] as String?,
      mimeTypeName: json['mimeTypeName'] as String?,
    );

Map<String, dynamic> _$ContentListToJson(ContentList instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'digitalContentTypeName': instance.digitalContentTypeName,
      'contentName': instance.contentName,
      'contentDescription': instance.contentDescription,
      'allowDownload': instance.allowDownload,
      'mediaUniqueName': instance.mediaUniqueName,
      'mediaPath': instance.mediaPath,
      'mimeTypeName': instance.mimeTypeName,
    };