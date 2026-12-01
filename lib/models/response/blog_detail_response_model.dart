import 'dart:convert';

BlogDetailResponseModel blogDetailResponseModelFromJson(String str) => BlogDetailResponseModel.fromJson(json.decode(str));
String blogDetailResponseModelToJson(BlogDetailResponseModel data) => json.encode(data.toJson());
class BlogDetailResponseModel {
  BlogDetailResponseModel({
      BlogModel? blogModel, 
      dynamic errorCode, 
      dynamic errorMessage, 
      bool? result, 
      bool? hasError, 
      dynamic customModelState, 
      num? id, 
      dynamic message,}){
    _blogModel = blogModel;
    _errorCode = errorCode;
    _errorMessage = errorMessage;
    _result = result;
    _hasError = hasError;
    _customModelState = customModelState;
    _id = id;
    _message = message;
}

  BlogDetailResponseModel.fromJson(dynamic json) {
    _blogModel = json['blogModel'] != null ? BlogModel.fromJson(json['blogModel']) : null;
    _errorCode = json['errorCode'];
    _errorMessage = json['errorMessage'];
    _result = json['result'];
    _hasError = json['hasError'];
    _customModelState = json['customModelState'];
    _id = json['id'];
    _message = json['message'];
  }
  BlogModel? _blogModel;
  dynamic _errorCode;
  dynamic _errorMessage;
  bool? _result;
  bool? _hasError;
  dynamic _customModelState;
  num? _id;
  dynamic _message;
BlogDetailResponseModel copyWith({  BlogModel? blogModel,
  dynamic errorCode,
  dynamic errorMessage,
  bool? result,
  bool? hasError,
  dynamic customModelState,
  num? id,
  dynamic message,
}) => BlogDetailResponseModel(  blogModel: blogModel ?? _blogModel,
  errorCode: errorCode ?? _errorCode,
  errorMessage: errorMessage ?? _errorMessage,
  result: result ?? _result,
  hasError: hasError ?? _hasError,
  customModelState: customModelState ?? _customModelState,
  id: id ?? _id,
  message: message ?? _message,
);
  BlogModel? get blogModel => _blogModel;
  dynamic get errorCode => _errorCode;
  dynamic get errorMessage => _errorMessage;
  bool? get result => _result;
  bool? get hasError => _hasError;
  dynamic get customModelState => _customModelState;
  num? get id => _id;
  dynamic get message => _message;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_blogModel != null) {
      map['blogModel'] = _blogModel?.toJson();
    }
    map['errorCode'] = _errorCode;
    map['errorMessage'] = _errorMessage;
    map['result'] = _result;
    map['hasError'] = _hasError;
    map['customModelState'] = _customModelState;
    map['id'] = _id;
    map['message'] = _message;
    return map;
  }

}

BlogModel blogModelFromJson(String str) => BlogModel.fromJson(json.decode(str));
String blogModelToJson(BlogModel data) => json.encode(data.toJson());
class BlogModel {
  BlogModel({
      num? blogId, 
      String? blogCode, 
      num? blogCategoryId, 
      dynamic blogCategoryName, 
      String? blogBannerImage, 
      String? blogTitle, 
      dynamic mediaId, 
      num? blogOwnerId, 
      num? blogWriterId, 
      String? publishDate, 
      num? viewerCount, 
      num? displayNumber, 
      bool? isActive, 
      String? blogContent, 
      String? blogOwnerName, 
      String? blogCreatorName, 
      dynamic blogCreatorImage, 
      num? id, 
      dynamic message, 
      num? statusId, 
      dynamic statusName,}){
    _blogId = blogId;
    _blogCode = blogCode;
    _blogCategoryId = blogCategoryId;
    _blogCategoryName = blogCategoryName;
    _blogBannerImage = blogBannerImage;
    _blogTitle = blogTitle;
    _mediaId = mediaId;
    _blogOwnerId = blogOwnerId;
    _blogWriterId = blogWriterId;
    _publishDate = publishDate;
    _viewerCount = viewerCount;
    _displayNumber = displayNumber;
    _isActive = isActive;
    _blogContent = blogContent;
    _blogOwnerName = blogOwnerName;
    _blogCreatorName = blogCreatorName;
    _blogCreatorImage = blogCreatorImage;
    _id = id;
    _message = message;
    _statusId = statusId;
    _statusName = statusName;
}

  BlogModel.fromJson(dynamic json) {
    _blogId = json['blogId'];
    _blogCode = json['blogCode'];
    _blogCategoryId = json['blogCategoryId'];
    _blogCategoryName = json['blogCategoryName'];
    _blogBannerImage = json['blogBannerImage'];
    _blogTitle = json['blogTitle'];
    _mediaId = json['mediaId'];
    _blogOwnerId = json['blogOwnerId'];
    _blogWriterId = json['blogWriterId'];
    _publishDate = json['publishDate'];
    _viewerCount = json['viewerCount'];
    _displayNumber = json['displayNumber'];
    _isActive = json['isActive'];
    _blogContent = json['blogContent'];
    _blogOwnerName = json['blogOwnerName'];
    _blogCreatorName = json['blogCreatorName'];
    _blogCreatorImage = json['blogCreatorImage'];
    _id = json['id'];
    _message = json['message'];
    _statusId = json['statusId'];
    _statusName = json['statusName'];
  }
  num? _blogId;
  String? _blogCode;
  num? _blogCategoryId;
  dynamic _blogCategoryName;
  String? _blogBannerImage;
  String? _blogTitle;
  dynamic _mediaId;
  num? _blogOwnerId;
  num? _blogWriterId;
  String? _publishDate;
  num? _viewerCount;
  num? _displayNumber;
  bool? _isActive;
  String? _blogContent;
  String? _blogOwnerName;
  String? _blogCreatorName;
  dynamic _blogCreatorImage;
  num? _id;
  dynamic _message;
  num? _statusId;
  dynamic _statusName;
BlogModel copyWith({  num? blogId,
  String? blogCode,
  num? blogCategoryId,
  dynamic blogCategoryName,
  String? blogBannerImage,
  String? blogTitle,
  dynamic mediaId,
  num? blogOwnerId,
  num? blogWriterId,
  String? publishDate,
  num? viewerCount,
  num? displayNumber,
  bool? isActive,
  String? blogContent,
  String? blogOwnerName,
  String? blogCreatorName,
  dynamic blogCreatorImage,
  num? id,
  dynamic message,
  num? statusId,
  dynamic statusName,
}) => BlogModel(  blogId: blogId ?? _blogId,
  blogCode: blogCode ?? _blogCode,
  blogCategoryId: blogCategoryId ?? _blogCategoryId,
  blogCategoryName: blogCategoryName ?? _blogCategoryName,
  blogBannerImage: blogBannerImage ?? _blogBannerImage,
  blogTitle: blogTitle ?? _blogTitle,
  mediaId: mediaId ?? _mediaId,
  blogOwnerId: blogOwnerId ?? _blogOwnerId,
  blogWriterId: blogWriterId ?? _blogWriterId,
  publishDate: publishDate ?? _publishDate,
  viewerCount: viewerCount ?? _viewerCount,
  displayNumber: displayNumber ?? _displayNumber,
  isActive: isActive ?? _isActive,
  blogContent: blogContent ?? _blogContent,
  blogOwnerName: blogOwnerName ?? _blogOwnerName,
  blogCreatorName: blogCreatorName ?? _blogCreatorName,
  blogCreatorImage: blogCreatorImage ?? _blogCreatorImage,
  id: id ?? _id,
  message: message ?? _message,
  statusId: statusId ?? _statusId,
  statusName: statusName ?? _statusName,
);
  num? get blogId => _blogId;
  String? get blogCode => _blogCode;
  num? get blogCategoryId => _blogCategoryId;
  dynamic get blogCategoryName => _blogCategoryName;
  String? get blogBannerImage => _blogBannerImage;
  String? get blogTitle => _blogTitle;
  dynamic get mediaId => _mediaId;
  num? get blogOwnerId => _blogOwnerId;
  num? get blogWriterId => _blogWriterId;
  String? get publishDate => _publishDate;
  num? get viewerCount => _viewerCount;
  num? get displayNumber => _displayNumber;
  bool? get isActive => _isActive;
  String? get blogContent => _blogContent;
  String? get blogOwnerName => _blogOwnerName;
  String? get blogCreatorName => _blogCreatorName;
  dynamic get blogCreatorImage => _blogCreatorImage;
  num? get id => _id;
  dynamic get message => _message;
  num? get statusId => _statusId;
  dynamic get statusName => _statusName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['blogId'] = _blogId;
    map['blogCode'] = _blogCode;
    map['blogCategoryId'] = _blogCategoryId;
    map['blogCategoryName'] = _blogCategoryName;
    map['blogBannerImage'] = _blogBannerImage;
    map['blogTitle'] = _blogTitle;
    map['mediaId'] = _mediaId;
    map['blogOwnerId'] = _blogOwnerId;
    map['blogWriterId'] = _blogWriterId;
    map['publishDate'] = _publishDate;
    map['viewerCount'] = _viewerCount;
    map['displayNumber'] = _displayNumber;
    map['isActive'] = _isActive;
    map['blogContent'] = _blogContent;
    map['blogOwnerName'] = _blogOwnerName;
    map['blogCreatorName'] = _blogCreatorName;
    map['blogCreatorImage'] = _blogCreatorImage;
    map['id'] = _id;
    map['message'] = _message;
    map['statusId'] = _statusId;
    map['statusName'] = _statusName;
    return map;
  }
}