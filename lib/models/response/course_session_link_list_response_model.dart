class CourseSessionLinkListResponseModel {
  final CourseSessionLinkList? courseSessionLinkList;
  final String? message;
  final bool? result;

  CourseSessionLinkListResponseModel({
    this.courseSessionLinkList,
    this.message,
    this.result
  });

  factory CourseSessionLinkListResponseModel.fromJson(Map<String, dynamic> data) =>
      _$CourseSessionLinkListResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$CourseSessionLinkListResponseModelToJson(this);
}

CourseSessionLinkListResponseModel _$CourseSessionLinkListResponseModelFromJson(Map<String, dynamic> json) =>
    CourseSessionLinkListResponseModel(
      courseSessionLinkList: json['courseSessionLinkList'] == null
          ? null
          : CourseSessionLinkList.fromJson(
          json['courseSessionLinkList'] as Map<String, dynamic>),
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$CourseSessionLinkListResponseModelToJson(
    CourseSessionLinkListResponseModel instance) =>
    <String, dynamic>{
      'courseSessionLinkList': instance.courseSessionLinkList,
      'message': instance.message,
      'result': instance.result,
    };

class CourseSessionLinkList {
  final List<SessionLinkList>? sessionLinkList;

  CourseSessionLinkList({
    this.sessionLinkList,
  });

  factory CourseSessionLinkList.fromJson(Map<String, dynamic> data) =>
      _$CourseSessionLinkListFromJson(data);

  Map<String, dynamic> toJson() => _$CourseSessionLinkListToJson(this);
}

CourseSessionLinkList _$CourseSessionLinkListFromJson(
    Map<String, dynamic> json) =>
    CourseSessionLinkList(
      sessionLinkList: (json['sessionLinkList'] as List<dynamic>?)
          ?.map((e) => SessionLinkList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CourseSessionLinkListToJson(
    CourseSessionLinkList instance) => <String, dynamic>{
  'sessionLinkList': instance.sessionLinkList?.map((e) => e.toJson()).toList(),
};

class SessionLinkList {
  final int? sessionLinkId;
  final int? courseId;
  final int? sessionId;
  final int? moduleId;
  final String? sessionLink;
  final String? sessionLinkDescription;

  SessionLinkList(
      {
        this.sessionLinkId,
        this.courseId,
        this.sessionId,
        this.moduleId,
        this.sessionLink,
        this.sessionLinkDescription,
      });

  factory SessionLinkList.fromJson(Map<String, dynamic> data) =>
      _$SessionLinkListFromJson(data);

  Map<String, dynamic> toJson() => _$SessionLinkListToJson(this);
}

SessionLinkList _$SessionLinkListFromJson(Map<String, dynamic> json) =>
    SessionLinkList(
      sessionLinkId: json['sessionLinkId'] as int?,
      courseId: json['courseId'] as int?,
      sessionId: json['sessionId'] as int?,
      moduleId: json['moduleId'] as int?,
      sessionLink: json['sessionLink'] as String?,
      sessionLinkDescription: json['sessionLinkDescription'] as String?,
    );

Map<String, dynamic> _$SessionLinkListToJson(SessionLinkList instance) =>
    <String, dynamic>{
      'sessionLinkId': instance.sessionLinkId,
      'courseId': instance.courseId,
      'sessionId': instance.sessionId,
      'moduleId': instance.moduleId,
      'sessionLink': instance.sessionLink,
      'sessionLinkDescription': instance.sessionLinkDescription,
    };

