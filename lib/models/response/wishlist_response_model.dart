class WishListResponseModel {
  final WishList? wishList;
  final String? message;

  WishListResponseModel({this.wishList, this.message});

  factory WishListResponseModel.fromJson(Map<String, dynamic> data) =>
      _$WishListResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$WishListResponseModelToJson(this);
}

WishListResponseModel _$WishListResponseModelFromJson(
    Map<String, dynamic> json) =>
    WishListResponseModel(
      wishList: json['wishList'] == null
          ? null
          : WishList.fromJson(
          json['wishList'] as Map<String, dynamic>),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$WishListResponseModelToJson(
    WishListResponseModel instance) =>
    <String, dynamic>{
      'wishList': instance.wishList,
      'message': instance.message,
    };

class WishList {
  final List<ListOfWish>? listOfWish;

  WishList({
    this.listOfWish,
  });

  factory WishList.fromJson(Map<String, dynamic> data) =>
      _$WishListFromJson(data);

  Map<String, dynamic> toJson() => _$WishListToJson(this);
}

WishList _$WishListFromJson(Map<String, dynamic> json) =>
    WishList(
      listOfWish: (json['wishList'] as List<dynamic>?)
          ?.map((e) => ListOfWish.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$WishListToJson(WishList instance) =>
    <String, dynamic>{
      'wishList':
      instance.listOfWish?.map((e) => e.toJson()).toList(),
    };

class ListOfWish {
  final int? wishListId;
  final int? userId;
  final int? productId;
  final String? productName;
  final String? categoryName;
  final double? mrpPrice;
  final double? salePrice;
  final String? shortDescription;
  final String? longDescription;
  final String? mediaUniqueName;
  final String? mediaPath;

  ListOfWish({
    this.wishListId,
    this.userId,
    this.productId,
    this.productName,
    this.categoryName,
    this.mrpPrice,
    this.salePrice,
    this.shortDescription,
    this.longDescription,
    this.mediaUniqueName,
    this.mediaPath,
  });

  factory ListOfWish.fromJson(Map<String, dynamic> data) =>
      _$ListOfWishFromJson(data);

  Map<String, dynamic> toJson() => _$ListOfWishToJson(this);
}

ListOfWish _$ListOfWishFromJson(Map<String, dynamic> json) =>
    ListOfWish(
      wishListId: json['wishListId'] as int?,
      userId: json['userId'] as int?,
      productId: json['productId'] as int?,
      productName: json['productName'] as String?,
      categoryName: json['categoryName'] as String?,
      mrpPrice: json['mrpPrice'] as double?,
      salePrice: json['salePrice'] as double?,
      shortDescription: json['shortDescription'] as String?,
      longDescription: json['longDescription'] as String?,
      mediaUniqueName: json['mediaUniqueName'] as String?,
      mediaPath: json['mediaPath'] as String?,
    );

Map<String, dynamic> _$ListOfWishToJson(ListOfWish instance) =>
    <String, dynamic>{
      'wishListId': instance.wishListId,
      'userId': instance.userId,
      'productId': instance.productId,
      'productName': instance.productName,
      'categoryName': instance.categoryName,
      'mrpPrice': instance.mrpPrice,
      'salePrice': instance.salePrice,
      'shortDescription': instance.shortDescription,
      'longDescription': instance.longDescription,
      'mediaUniqueName': instance.mediaUniqueName,
      'mediaPath': instance.mediaPath,
    };