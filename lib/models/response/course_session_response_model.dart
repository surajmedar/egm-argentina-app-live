class CourseSessionResponseModel {
  final CourseSessionList? courseSessionList;
  final String? message;
  final bool? result;

  CourseSessionResponseModel({this.courseSessionList, this.message, this.result});

  factory CourseSessionResponseModel.fromJson(Map<String, dynamic> data) =>
      _$CourseSessionResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$CourseSessionResponseModelToJson(this);
}

CourseSessionResponseModel _$CourseSessionResponseModelFromJson(
    Map<String, dynamic> json) =>
    CourseSessionResponseModel(
      courseSessionList: json['courseSessionList'] == null
          ? null
          : CourseSessionList.fromJson(
          json['courseSessionList'] as Map<String, dynamic>),
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$CourseSessionResponseModelToJson(
    CourseSessionResponseModel instance) =>
    <String, dynamic>{
      'courseSessionList': instance.courseSessionList,
      'message': instance.message,
      'result': instance.result,
    };

class CourseSessionList {
  final List<CourseListOfSession>? courseListOfSession;
  final List<CourseSessionLocaleValueList>? courseSessionLocaleValueList;

  CourseSessionList({
    this.courseListOfSession,
    this.courseSessionLocaleValueList,
  });

  factory CourseSessionList.fromJson(Map<String, dynamic> data) =>
      _$CourseSessionListFromJson(data);

  Map<String, dynamic> toJson() => _$CourseSessionListToJson(this);
}

CourseSessionList _$CourseSessionListFromJson(Map<String, dynamic> json) =>
    CourseSessionList(
      courseListOfSession: (json['courseSessionList'] as List<dynamic>?)
          ?.map((e) => CourseListOfSession.fromJson(e as Map<String, dynamic>))
          .toList(),
      courseSessionLocaleValueList: (json['courseSessionLocaleValueList']
      as List<dynamic>?)
          ?.map((e) =>
          CourseSessionLocaleValueList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CourseSessionListToJson(CourseSessionList instance) =>
    <String, dynamic>{
      'courseSessionList':
      instance.courseListOfSession?.map((e) => e.toJson()).toList(),
      'courseSessionLocaleValueList':
      instance.courseSessionLocaleValueList?.map((e) => e.toJson()).toList(),
    };

class CourseListOfSession {
  final int? moduleId;
  final int? courseId;
  final int? sessionId;
  final String? sessionName;

  CourseListOfSession({
    this.moduleId,
    this.courseId,
    this.sessionId,
    this.sessionName,
  });

  factory CourseListOfSession.fromJson(Map<String, dynamic> data) =>
      _$CourseListOfSessionFromJson(data);

  Map<String, dynamic> toJson() => _$CourseListOfSessionToJson(this);
}

CourseListOfSession _$CourseListOfSessionFromJson(Map<String, dynamic> json) =>
    CourseListOfSession(
      moduleId: json['moduleId'] as int?,
      courseId: json['courseId'] as int?,
      sessionId: json['sessionId'] as int?,
      sessionName: json['sessionName'] as String?,
    );

Map<String, dynamic> _$CourseListOfSessionToJson(CourseListOfSession instance) =>
    <String, dynamic>{
      'moduleId': instance.moduleId,
      'courseId': instance.courseId,
      'sessionId': instance.sessionId,
      'sessionName': instance.sessionName,
    };

class CourseSessionLocaleValueList {
  final int? sessionId;
  final String? sessionName;

  CourseSessionLocaleValueList({
    this.sessionId,
    this.sessionName,
  });

  factory CourseSessionLocaleValueList.fromJson(Map<String, dynamic> data) =>
      _$CourseSessionLocaleValueListFromJson(data);

  Map<String, dynamic> toJson() => _$CourseSessionLocaleValueListToJson(this);
}

CourseSessionLocaleValueList _$CourseSessionLocaleValueListFromJson(
    Map<String, dynamic> json) =>
    CourseSessionLocaleValueList(
      sessionId: json['sessionId'] as int?,
      sessionName: json['sessionName'] as String?,
    );

Map<String, dynamic> _$CourseSessionLocaleValueListToJson(
    CourseSessionLocaleValueList instance) =>
    <String, dynamic>{
      'sessionId': instance.sessionId,
      'sessionName': instance.sessionName,
    };
