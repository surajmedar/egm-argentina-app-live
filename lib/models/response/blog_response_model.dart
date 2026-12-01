class BlogResponseModel {
  final BlogListModel? blogListModel;
  final String? errorMessage;
  final String? message;
  final bool? result;

  BlogResponseModel(
      {
        this.blogListModel,
        this.errorMessage,
        this.message,
        this.result
      });

  factory BlogResponseModel.fromJson(Map<String, dynamic> data) =>
      _$ProductResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$ProductResponseModelToJson(this);
}

BlogResponseModel _$ProductResponseModelFromJson(Map<String, dynamic> json) =>
    BlogResponseModel(
      blogListModel: json['blogListModel'] == null
          ? null
          : BlogListModel.fromJson(json['blogListModel'] as Map<String, dynamic>),
      errorMessage: json['errorMessage'] as String?,
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$ProductResponseModelToJson(BlogResponseModel instance) =>
    <String, dynamic>{
      'blogListModel': instance.blogListModel,
      'errorMessage': instance.errorMessage,
      'message': instance.message,
      'result': instance.result,
    };

class BlogListModel {
  final List<BlogList>? blogList;
  BlogListModel({this.blogList});

  factory BlogListModel.fromJson(Map<String, dynamic> data) =>
      _$ProductListModelFromJson(data);

  Map<String, dynamic> toJson() => _$ProductListModelToJson(this);
}

BlogListModel _$ProductListModelFromJson(Map<String, dynamic> json) =>
    BlogListModel(
      blogList: (json['blogList'] as List<dynamic>?)
          ?.map((e) => BlogList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProductListModelToJson(BlogListModel instance) =>
    <String, dynamic>{
      'blogList': instance.blogList?.map((e) => e.toJson()).toList(),
    };

class BlogList {
  final int? blogId;
  final String? blogCode;
  final int? blogCategoryId;
  final String? blogCategoryName;
  final String? blogBannerImage;
  final String? blogTitle;
  final int? mediaId;
  final int? blogOwnerId;
  final int? blogWriterId;
  final int? viewerCount;
  final int? displayNumber;
  final bool? isActive;
  final String? blogContent;
  final String? blogOwnerName;
  final String? blogCreatorName;
  final String? blogCreatorImage;
  final String? publishDate;


  BlogList({
    this.blogId, this.blogCode, this.blogCategoryId, this.blogCategoryName,
    this.blogBannerImage, this.blogTitle, this.mediaId, this.blogOwnerId,
    this.blogWriterId, this.viewerCount, this.displayNumber, this.isActive,
    this.blogContent, this.blogOwnerName, this.blogCreatorName, this.blogCreatorImage,this.publishDate,
});

  factory BlogList.fromJson(Map<String, dynamic> data) =>
      _$ProductListFromJson(data);

  Map<String, dynamic> toJson() => _$ProductListToJson(this);
}

BlogList _$ProductListFromJson(Map<String, dynamic> json) =>
    BlogList(
      blogId: json['blogId'] as int?,
      blogCode: json['blogCode'] as String?,
      blogCategoryId: json['blogCategoryId'] as int?,
      blogCategoryName: json['blogCategoryName'] as String?,
      blogBannerImage: json['blogBannerImage'] as String?,
      blogTitle: json['blogTitle'] as String?,
      mediaId: json['mediaId'] as int?,
      blogOwnerId: json['blogOwnerId'] as int?,
      blogWriterId: json['blogWriterId'] as int?,
      viewerCount: json['viewerCount'] as int?,
      displayNumber: json['displayNumber'] as int?,
      isActive: json['isActive'] as bool?,
      blogContent: json['blogContent'] as String?,
      blogOwnerName: json['blogOwnerName'] as String?,
      blogCreatorName: json['blogCreatorName'] as String?,
      blogCreatorImage: json['blogCreatorImage'] as String?,
      publishDate: json['publishDate'] as String?,
    );

Map<String, dynamic> _$ProductListToJson(BlogList instance) =>
    <String, dynamic>{
      'blogId': instance.blogId,
      'blogCode': instance.blogCode,
      'blogCategoryId': instance.blogCategoryId,
      'blogCategoryName': instance.blogCategoryName,
      'blogBannerImage': instance.blogBannerImage,
      'blogTitle': instance.blogTitle,
      'mediaId': instance.mediaId,
      'blogOwnerId': instance.blogOwnerId,
      'blogWriterId': instance.blogWriterId,
      'viewerCount': instance.viewerCount,
      'displayNumber': instance.displayNumber,
      'isActive': instance.isActive,
      'blogContent': instance.blogContent,
      'blogOwnerName': instance.blogOwnerName,
      'blogCreatorName': instance.blogCreatorName,
      'blogCreatorImage': instance.blogCreatorImage,
      'publishDate': instance.publishDate,
    };