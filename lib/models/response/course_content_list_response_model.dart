class CourseContentListResponseModel {
  final CourseContentList? courseContentList;
  final String? message;
  final bool? result;

  CourseContentListResponseModel({
    this.courseContentList,
    this.message,
    this.result
  });

  factory CourseContentListResponseModel.fromJson(Map<String, dynamic> data) =>
      _$CourseContentListResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$CourseContentListResponseModelToJson(this);
}

CourseContentListResponseModel _$CourseContentListResponseModelFromJson(Map<String, dynamic> json) =>
    CourseContentListResponseModel(
      courseContentList: json['courseContentList'] == null
          ? null
          : CourseContentList.fromJson(
          json['courseContentList'] as Map<String, dynamic>),
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$CourseContentListResponseModelToJson(
    CourseContentListResponseModel instance) =>
    <String, dynamic>{
      'courseContentList': instance.courseContentList,
      'message': instance.message,
      'result': instance.result,
    };

class CourseContentList {
  final List<ContentList>? contentList;

  CourseContentList({
    this.contentList,
  });

  factory CourseContentList.fromJson(Map<String, dynamic> data) =>
      _$CourseContentListFromJson(data);

  Map<String, dynamic> toJson() => _$CourseContentListToJson(this);
}

CourseContentList _$CourseContentListFromJson(
    Map<String, dynamic> json) =>
    CourseContentList(
      contentList: (json['contentList'] as List<dynamic>?)
          ?.map((e) => ContentList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CourseContentListToJson(
    CourseContentList instance) => <String, dynamic>{
  'contentList': instance.contentList?.map((e) => e.toJson()).toList(),
};

class ContentList {
  final int? contentId;
  final int? courseId;
  final int? sessionId;
  final int? moduleId;
  final String? digitalContentTypeName;
  final String? contentName;
  final String? contentDescription;
  final bool? allowDownload;
  final String? mimeTypeName;
  final String? mediaUniqueName;
  final String? mediaPath;

  ContentList(
      {
        this.contentId,
        this.courseId,
        this.sessionId,
        this.moduleId,
        this.digitalContentTypeName,
        this.contentName,
        this.contentDescription,
        this.allowDownload,
        this.mimeTypeName,
        this.mediaUniqueName,
        this.mediaPath,
      });

  factory ContentList.fromJson(Map<String, dynamic> data) =>
      _$ContentListFromJson(data);

  Map<String, dynamic> toJson() => _$ContentListToJson(this);
}

ContentList _$ContentListFromJson(Map<String, dynamic> json) =>
    ContentList(
      contentId: json['contentId'] as int?,
      courseId: json['courseId'] as int?,
      sessionId: json['sessionId'] as int?,
      moduleId: json['moduleId'] as int?,
      digitalContentTypeName: json['digitalContentTypeName'] as String?,
      contentName: json['contentName'] as String?,
      contentDescription: json['contentDescription'] as String?,
      allowDownload: json['allowDownload'] as bool?,
      mimeTypeName: json['mimeTypeName'] as String?,
      mediaUniqueName: json['mediaUniqueName'] as String?,
      mediaPath: json['mediaPath'] as String?,
    );

Map<String, dynamic> _$ContentListToJson(ContentList instance) =>
    <String, dynamic>{
      'contentId': instance.contentId,
      'courseId': instance.courseId,
      'sessionId': instance.sessionId,
      'moduleId': instance.moduleId,
      'digitalContentTypeName': instance.digitalContentTypeName,
      'contentName': instance.contentName,
      'contentDescription': instance.contentDescription,
      'allowDownload': instance.allowDownload,
      'mimeTypeName': instance.mimeTypeName,
      'mediaUniqueName': instance.mediaUniqueName,
      'mediaPath': instance.mediaPath,
    };

