class CourseResponseModel {
  final CourseList? courseList;
  final String? errorMessage;
  final String? message;
  final bool? result;

  CourseResponseModel(
      {
        this.courseList,
        this.errorMessage,
        this.message,
        this.result
      });

  factory CourseResponseModel.fromJson(Map<String, dynamic> data) =>
      _$CourseResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$CourseResponseModelToJson(this);
}

CourseResponseModel _$CourseResponseModelFromJson(Map<String, dynamic> json) =>
    CourseResponseModel(
      courseList: json['courseList'] == null
          ? null
          : CourseList.fromJson(json['courseList'] as Map<String, dynamic>),
      errorMessage: json['errorMessage'] as String?,
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$CourseResponseModelToJson(CourseResponseModel instance) =>
    <String, dynamic>{
      'courseList': instance.courseList,
      'errorMessage': instance.errorMessage,
      'message': instance.message,
      'result': instance.result,
    };

class CourseList {
  final List<ListCourse>? listCourse;
  final String? message;
  CourseList({this.listCourse,this.message});

  factory CourseList.fromJson(Map<String, dynamic> data) =>
      _$CourseListModelFromJson(data);

  Map<String, dynamic> toJson() => _$CourseListModelToJson(this);
}

CourseList _$CourseListModelFromJson(Map<String, dynamic> json) =>
    CourseList(
      listCourse: (json['courseList'] as List<dynamic>?)
          ?.map((e) => ListCourse.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$CourseListModelToJson(CourseList instance) =>
    <String, dynamic>{
      'courseList': instance.listCourse?.map((e) => e.toJson()).toList(),
      'message': instance.message,
    };

class ListCourse {
  final int? courseId;
  final String? courseName;
  final String? instructorName;
  final int? mediaId;
  final int? moduleCount;
  final int? sessionCount;
  final int? questionCount;
  final double? mrpPrice;
  final double? salePrice;
  final String? courseDescription;
  final String? mediaUniqueName;
  final String? mediaPath;

  ListCourse({
    this.courseId,
    this.courseName,
    this.instructorName,
    this.mediaId,
    this.moduleCount,
    this.sessionCount,
    this.questionCount,
    this.mrpPrice,
    this.salePrice,
    this.courseDescription,
    this.mediaUniqueName,
    this.mediaPath,
  });

  factory ListCourse.fromJson(Map<String, dynamic> data) =>
      _$CourseListFromJson(data);

  Map<String, dynamic> toJson() => _$ListCourseToJson(this);
}

ListCourse _$CourseListFromJson(Map<String, dynamic> json) =>
    ListCourse(
      courseId: json['courseId'] as int?,
      courseName: json['courseName'] as String?,
      instructorName: json['instructorName'] as String?,
      mediaId: json['mediaId'] as int?,
      moduleCount: json['moduleCount'] as int?,
      sessionCount: json['sessionCount'] as int?,
      questionCount: json['questionCount'] as int?,
      mrpPrice: json['mrpPrice'] as double?,
      salePrice: json['salePrice'] as double?,
      courseDescription: json['courseDescription'] as String?,
      mediaUniqueName: json['mediaUniqueName'] as String?,
      mediaPath: json['mediaPath'] as String?,
    );

Map<String, dynamic> _$ListCourseToJson(ListCourse instance) =>
    <String, dynamic>{
      'courseId': instance.courseId,
      'courseName': instance.courseName,
      'instructorName': instance.instructorName,
      'mediaId': instance.mediaId,
      'moduleCount': instance.moduleCount,
      'sessionCount': instance.sessionCount,
      'questionCount': instance.questionCount,
      'mrpPrice': instance.mrpPrice,
      'salePrice': instance.salePrice,
      'courseDescription': instance.courseDescription,
      'mediaUniqueName': instance.mediaUniqueName,
      'mediaPath': instance.mediaPath,
    };