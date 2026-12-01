class CategoryResponseModel {
  final CategoryListModel? categoryListModel;
  final String? errorMessage;
  final int? id;
  final String? message;
  final bool? result;

  CategoryResponseModel(
      {
        this.categoryListModel,
        this.errorMessage,
        this.id,
        this.message,
        this.result
      });

  factory CategoryResponseModel.fromJson(Map<String, dynamic> data) =>
      _$CategoryResponseFromJson(data);

  Map<String, dynamic> toJson() => _$CategoryResponseToJson(this);
}

CategoryResponseModel _$CategoryResponseFromJson(Map<String, dynamic> json) =>
    CategoryResponseModel(
      categoryListModel: json['categoryListModel'] == null
          ? null : CategoryListModel.fromJson(json['categoryListModel'] as Map<String, dynamic>),
      errorMessage: json['errorMessage'] as String?,
      id: json['id'] as int?,
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$CategoryResponseToJson(CategoryResponseModel instance) =>
    <String, dynamic>{
      'categoryListModel': instance.categoryListModel,
      'errorMessage': instance.errorMessage,
      'message': instance.message,
      'id': instance.id,
      'result': instance.result,
    };

class CategoryListModel {
  final List<CategoryList>? categoryList;
  CategoryListModel({this.categoryList});

  factory CategoryListModel.fromJson(Map<String, dynamic> data) =>
      _$CategoryListModelFromJson(data);

  Map<String, dynamic> toJson() => _$CategoryListModelToJson(this);
}

CategoryListModel _$CategoryListModelFromJson(Map<String, dynamic> json) =>
    CategoryListModel(
      categoryList: (json['categoryList'] as List<dynamic>?)
          ?.map((e) => CategoryList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CategoryListModelToJson(CategoryListModel instance) =>
    <String, dynamic>{
      'categoryList': instance.categoryList?.map((e) => e.toJson()).toList(),
    };

class CategoryList {
  final int? categoryId;
  final String? categoryName;
  final String? categoryCode;
  final bool? isParentCategory;
  final bool? isCategoryDisplayOnMenu;
  final int? displayNumber;
  final int? catalogId;
  final int? mediaId;
  final int? parentCategoryId;
  final String? categoryImage;
  final String? description;
  final bool? isActive;


  CategoryList({
    this.categoryId,
    this.categoryName,
    this.categoryCode,
    this.isParentCategory,
    this.isCategoryDisplayOnMenu,
    this.displayNumber,
    this.catalogId,
    this.mediaId,
    this.parentCategoryId,
    this.categoryImage,
    this.description,
    this.isActive
  });

  factory CategoryList.fromJson(Map<String, dynamic> data) =>
      _$SliderBannersFromJson(data);

  Map<String, dynamic> toJson() => _$SliderBannersToJson(this);
}

CategoryList _$SliderBannersFromJson(Map<String, dynamic> json) =>
    CategoryList(
      categoryId: json['categoryId'] as int?,
      categoryName: json['categoryName'] as String?,
      categoryCode: json['categoryCode'] as String?,
      isParentCategory: json['isParentCategory'] as bool?,
      isCategoryDisplayOnMenu: json['isCategoryDisplayOnMenu'] as bool?,
      displayNumber: json['displayNumber'] as int?,
      catalogId: json['catalogId'] as int?,
      mediaId: json['mediaId'] as int?,
      parentCategoryId: json['parentCategoryId'] as int?,
      categoryImage: json['categoryImage'] as String?,
      description: json['description'] as String?,
      isActive: json['isActive'] as bool?,
    );

Map<String, dynamic> _$SliderBannersToJson(CategoryList instance) =>
    <String, dynamic>{
      'categoryId': instance.categoryId,
      'categoryName': instance.categoryName,
      'categoryCode': instance.categoryCode,
      'isParentCategory': instance.isParentCategory,
      'isCategoryDisplayOnMenu': instance.isCategoryDisplayOnMenu,
      'displayNumber': instance.displayNumber,
      'catalogId': instance.catalogId,
      'mediaId': instance.mediaId,
      'parentCategoryId': instance.parentCategoryId,
      'categoryImage': instance.categoryImage,
      'description': instance.description,
      'isActive': instance.isActive,
    };

