class VbsCategoryResponseModel {
  final VbsCategoryListModel? vbsCategoryListModel;
  final String? message;

  VbsCategoryResponseModel({this.vbsCategoryListModel, this.message});

  factory VbsCategoryResponseModel.fromJson(Map<String, dynamic> data) =>
      _$VbsCategoryResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$VbsCategoryResponseModelToJson(this);
}

VbsCategoryResponseModel _$VbsCategoryResponseModelFromJson(
    Map<String, dynamic> json) =>
    VbsCategoryResponseModel(
      vbsCategoryListModel: json['vbsCategoryListModel'] == null
          ? null
          : VbsCategoryListModel.fromJson(
          json['vbsCategoryListModel'] as Map<String, dynamic>),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$VbsCategoryResponseModelToJson(
    VbsCategoryResponseModel instance) =>
    <String, dynamic>{
      'vbsCategoryListModel': instance.vbsCategoryListModel,
      'message': instance.message,
    };

class VbsCategoryListModel {
  final List<VbsCategoryList>? vbsCategoryList;

  VbsCategoryListModel({
    this.vbsCategoryList,
  });

  factory VbsCategoryListModel.fromJson(Map<String, dynamic> data) =>
      _$VbsCategoryListModelFromJson(data);

  Map<String, dynamic> toJson() => _$VbsCategoryListModelToJson(this);
}

VbsCategoryListModel _$VbsCategoryListModelFromJson(Map<String, dynamic> json) =>
    VbsCategoryListModel(
      vbsCategoryList: (json['vbsCategoryList'] as List<dynamic>?)
          ?.map((e) => VbsCategoryList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$VbsCategoryListModelToJson(VbsCategoryListModel instance) =>
    <String, dynamic>{
      'vbsCategoryList': instance.vbsCategoryList?.map((e) => e.toJson()).toList(),
    };

class VbsCategoryList {
  final int? vbsCategoryId;
  final int? vbsId;
  final String? vbsCategoryCode;
  final String? vbsCategoryTitle;
  final String? description;
  final int? productCategoryId;
  final String? vbsCategoryImage;

  VbsCategoryList({
    this.vbsCategoryId,
    this.vbsId,
    this.vbsCategoryCode,
    this.vbsCategoryTitle,
    this.description,
    this.productCategoryId,
    this.vbsCategoryImage,
  });

  factory VbsCategoryList.fromJson(Map<String, dynamic> data) =>
      _$VbsCategoryListFromJson(data);

  Map<String, dynamic> toJson() => _$VbsCategoryListToJson(this);
}

VbsCategoryList _$VbsCategoryListFromJson(Map<String, dynamic> json) =>
    VbsCategoryList(
      vbsCategoryId: json['vbsCategoryId'] as int?,
      vbsId: json['vbsId'] as int?,
      vbsCategoryCode: json['vbsCategoryCode'] as String?,
      vbsCategoryTitle: json['vbsCategoryTitle'] as String?,
      description: json['description'] as String?,
      productCategoryId: json['productCategoryId'] as int?,
      vbsCategoryImage: json['vbsCategoryImage'] as String?,
    );

Map<String, dynamic> _$VbsCategoryListToJson(VbsCategoryList instance) =>
    <String, dynamic>{
      'vbsCategoryId': instance.vbsCategoryId,
      'vbsId': instance.vbsId,
      'vbsCategoryCode': instance.vbsCategoryCode,
      'vbsCategoryTitle': instance.vbsCategoryTitle,
      'description': instance.description,
      'productCategoryId': instance.productCategoryId,
      'vbsCategoryImage': instance.vbsCategoryImage,
    };