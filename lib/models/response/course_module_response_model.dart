class CourseModuleResponseModel {
  final CourseModuleList? courseModuleList;
  final String? message;
  final bool? result;

  CourseModuleResponseModel(
      {this.courseModuleList,
        this.message,
        this.result});

  factory CourseModuleResponseModel.fromJson(Map<String, dynamic> data) =>
      _$CourseModuleResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$CourseModuleResponseModelToJson(this);
}

CourseModuleResponseModel _$CourseModuleResponseModelFromJson(Map<String, dynamic> json) =>
    CourseModuleResponseModel(
      courseModuleList: json['courseModuleList'] == null
          ? null
          : CourseModuleList.fromJson(
          json['courseModuleList'] as Map<String, dynamic>),
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$CourseModuleResponseModelToJson(
    CourseModuleResponseModel instance) =>
    <String, dynamic>{
      'courseModuleList': instance.courseModuleList,
      'message': instance.message,
      'result': instance.result,
    };

class CourseModuleList {
  final List<CourseListOfModule>? courseModuleList;
  final List<CourseModuleLocaleValueList>? courseModuleLocaleValueList;

  CourseModuleList({
    this.courseModuleList,
    this.courseModuleLocaleValueList,
  });

  factory CourseModuleList.fromJson(Map<String, dynamic> data) =>
      _$CourseModuleListFromJson(data);

  Map<String, dynamic> toJson() => _$CourseModuleListToJson(this);
}

CourseModuleList _$CourseModuleListFromJson(
    Map<String, dynamic> json) =>
    CourseModuleList(
      courseModuleList: (json['courseModuleList'] as List<dynamic>?)
          ?.map((e) => CourseListOfModule.fromJson(e as Map<String, dynamic>))
          .toList(),
      courseModuleLocaleValueList: (json['courseModuleLocaleValueList'] as List<dynamic>?)
          ?.map((e) => CourseModuleLocaleValueList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CourseModuleListToJson(
    CourseModuleList instance) => <String, dynamic>{
  'courseModuleList': instance.courseModuleList?.map((e) => e.toJson()).toList(),
  'courseModuleLocaleValueList': instance.courseModuleLocaleValueList?.map((e) => e.toJson()).toList(),
    };

class CourseListOfModule {
  final int? moduleId;
  final int? courseId;
  final String? moduleName;

  CourseListOfModule(
      {
        this.moduleId,
        this.courseId,
        this.moduleName,
      });

  factory CourseListOfModule.fromJson(Map<String, dynamic> data) =>
      _$CourseListOfModuleFromJson(data);

  Map<String, dynamic> toJson() => _$CourseListOfModuleToJson(this);
}

CourseListOfModule _$CourseListOfModuleFromJson(Map<String, dynamic> json) =>
    CourseListOfModule(
      moduleId: json['moduleId'] as int?,
      courseId: json['courseId'] as int?,
      moduleName: json['moduleName'] as String?,
    );

Map<String, dynamic> _$CourseListOfModuleToJson(CourseListOfModule instance) =>
    <String, dynamic>{
      'moduleId': instance.moduleId,
      'courseId': instance.courseId,
      'moduleName': instance.moduleName,
    };

class CourseModuleLocaleValueList {
  final int? moduleId;
  final String? moduleName;
  final String? moduleDescription;

  CourseModuleLocaleValueList(
      {
        this.moduleId,
        this.moduleName,
        this.moduleDescription,
      });

  factory CourseModuleLocaleValueList.fromJson(Map<String, dynamic> data) =>
      _$CourseModuleLocaleValueListFromJson(data);

  Map<String, dynamic> toJson() => _$CourseModuleLocaleValueListToJson(this);
}

CourseModuleLocaleValueList _$CourseModuleLocaleValueListFromJson(Map<String, dynamic> json) =>
    CourseModuleLocaleValueList(
      moduleId: json['moduleId'] as int?,
      moduleName: json['moduleName'] as String?,
      moduleDescription: json['moduleDescription'] as String?,
    );

Map<String, dynamic> _$CourseModuleLocaleValueListToJson(CourseModuleLocaleValueList instance) =>
    <String, dynamic>{
      'moduleId': instance.moduleId,
      'moduleName': instance.moduleName,
      'moduleDescription': instance.moduleDescription,
    };

