class ProductMediaListResponseModel {
  final MediaListModel? mediaListModel;
  final String? errorMessage;
  final String? message;
  final bool? result;

  ProductMediaListResponseModel(
      {this.mediaListModel, this.errorMessage, this.message, this.result});

  factory ProductMediaListResponseModel.fromJson(Map<String, dynamic> data) =>
      _$ProductMediaListResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$ProductMediaListResponseModelToJson(this);
}

ProductMediaListResponseModel _$ProductMediaListResponseModelFromJson(
        Map<String, dynamic> json) =>
    ProductMediaListResponseModel(
      mediaListModel: json['mediaListModel'] == null
          ? null
          : MediaListModel.fromJson(
              json['mediaListModel'] as Map<String, dynamic>),
      errorMessage: json['errorMessage'] as String?,
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$ProductMediaListResponseModelToJson(
        ProductMediaListResponseModel instance) =>
    <String, dynamic>{
      'mediaListModel': instance.mediaListModel,
      'errorMessage': instance.errorMessage,
      'message': instance.message,
      'result': instance.result,
    };

class MediaListModel {
  final List<MediaList>? mediaList;

  MediaListModel({
    this.mediaList,
  });

  factory MediaListModel.fromJson(Map<String, dynamic> data) =>
      _$MediaListModelFromJson(data);

  Map<String, dynamic> toJson() => _$MediaListModelToJson(this);
}

MediaListModel _$MediaListModelFromJson(Map<String, dynamic> json) =>
    MediaListModel(
      mediaList: (json['mediaList'] as List<dynamic>?)
          ?.map((e) => MediaList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MediaListModelToJson(MediaListModel instance) =>
    <String, dynamic>{
      'mediaList': instance.mediaList?.map((e) => e.toJson()).toList(),
    };

class MediaList {
  final int? mediaId;
  final String? mediaUniqueName;
  final String? mediaPath;

  MediaList({
    this.mediaId,
    this.mediaUniqueName,
    this.mediaPath,
  });

  factory MediaList.fromJson(Map<String, dynamic> data) =>
      _$MediaListFromJson(data);

  Map<String, dynamic> toJson() => _$MediaListToJson(this);
}

MediaList _$MediaListFromJson(Map<String, dynamic> json) => MediaList(
      mediaId: json['mediaId'] as int?,
      mediaUniqueName: json['mediaUniqueName'] as String?,
      mediaPath: json['mediaPath'] as String?,
    );

Map<String, dynamic> _$MediaListToJson(MediaList instance) => <String, dynamic>{
      'mediaId': instance.mediaId,
      'mediaUniqueName': instance.mediaUniqueName,
      'mediaPath': instance.mediaPath,
    };
