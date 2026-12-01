class CourseSkillResponseModel {
  final CourseSkillList? courseSkillList;
  final String? message;
  final bool? result;

  CourseSkillResponseModel({this.courseSkillList, this.message, this.result});

  factory CourseSkillResponseModel.fromJson(Map<String, dynamic> data) =>
      _$CourseSkillResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$CourseSkillResponseModelToJson(this);
}

CourseSkillResponseModel _$CourseSkillResponseModelFromJson(
        Map<String, dynamic> json) =>
    CourseSkillResponseModel(
      courseSkillList: json['courseSkillList'] == null
          ? null
          : CourseSkillList.fromJson(
              json['courseSkillList'] as Map<String, dynamic>),
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$CourseSkillResponseModelToJson(
        CourseSkillResponseModel instance) =>
    <String, dynamic>{
      'courseSkillList': instance.courseSkillList,
      'message': instance.message,
      'result': instance.result,
    };

class CourseSkillList {
  final List<CourseListOfSkill>? courseSkillList;
  final List<CourseSkillLocaleValueList>? courseSkillLocaleValueList;

  CourseSkillList({
    this.courseSkillList,
    this.courseSkillLocaleValueList,
  });

  factory CourseSkillList.fromJson(Map<String, dynamic> data) =>
      _$CourseSkillListFromJson(data);

  Map<String, dynamic> toJson() => _$CourseSkillListToJson(this);
}

CourseSkillList _$CourseSkillListFromJson(Map<String, dynamic> json) =>
    CourseSkillList(
      courseSkillList: (json['courseSkillList'] as List<dynamic>?)
          ?.map((e) => CourseListOfSkill.fromJson(e as Map<String, dynamic>))
          .toList(),
      courseSkillLocaleValueList: (json['courseSkillLocaleValueList']
              as List<dynamic>?)
          ?.map((e) =>
              CourseSkillLocaleValueList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CourseSkillListToJson(CourseSkillList instance) =>
    <String, dynamic>{
      'courseSkillList':
          instance.courseSkillList?.map((e) => e.toJson()).toList(),
      'courseSkillLocaleValueList':
          instance.courseSkillLocaleValueList?.map((e) => e.toJson()).toList(),
    };

class CourseListOfSkill {
  final int? skillId;
  final int? courseId;
  final String? skillName;

  CourseListOfSkill({
    this.skillId,
    this.courseId,
    this.skillName,
  });

  factory CourseListOfSkill.fromJson(Map<String, dynamic> data) =>
      _$CourseListOfSkillFromJson(data);

  Map<String, dynamic> toJson() => _$CourseListOfSkillToJson(this);
}

CourseListOfSkill _$CourseListOfSkillFromJson(Map<String, dynamic> json) =>
    CourseListOfSkill(
      skillId: json['skillId'] as int?,
      courseId: json['courseId'] as int?,
      skillName: json['skillName'] as String?,
    );

Map<String, dynamic> _$CourseListOfSkillToJson(CourseListOfSkill instance) =>
    <String, dynamic>{
      'skillId': instance.skillId,
      'courseId': instance.courseId,
      'skillName': instance.skillName,
    };

class CourseSkillLocaleValueList {
  final int? skillId;
  final String? skillName;

  CourseSkillLocaleValueList({
    this.skillId,
    this.skillName,
  });

  factory CourseSkillLocaleValueList.fromJson(Map<String, dynamic> data) =>
      _$CourseSkillLocaleValueListFromJson(data);

  Map<String, dynamic> toJson() => _$CourseSkillLocaleValueListToJson(this);
}

CourseSkillLocaleValueList _$CourseSkillLocaleValueListFromJson(
        Map<String, dynamic> json) =>
    CourseSkillLocaleValueList(
      skillId: json['skillId'] as int?,
      skillName: json['skillName'] as String?,
    );

Map<String, dynamic> _$CourseSkillLocaleValueListToJson(
        CourseSkillLocaleValueList instance) =>
    <String, dynamic>{
      'skillId': instance.skillId,
      'skillName': instance.skillName,
    };
