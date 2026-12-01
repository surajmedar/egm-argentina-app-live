class SchoolListResponseModel {
  final int? id;
  final String? message;
  final List<SchoolList>? schoolList;

  SchoolListResponseModel({
    this.id,
    this.message,
    this.schoolList,
  });

  factory SchoolListResponseModel.fromJson(Map<String, dynamic> data) =>
      _$SchoolListResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$SchoolListResponseModelToJson(this);
}

SchoolListResponseModel _$SchoolListResponseModelFromJson(
    Map<String, dynamic> json) =>
    SchoolListResponseModel(
      schoolList: (json['list'] as List<dynamic>?)
          ?.map((e) => SchoolList.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: json['id'] as int?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$SchoolListResponseModelToJson(
    SchoolListResponseModel instance) =>
    <String, dynamic>{
      'list': instance.schoolList?.map((e) => e.toJson()).toList(),
      'id': instance.id,
      'message': instance.message,
    };

class SchoolList {
  final int? id;
  final String? text;

  SchoolList({
    this.id,
    this.text,
  });

  factory SchoolList.fromJson(Map<String, dynamic> data) =>
      _$SchoolListFromJson(data);

  Map<String, dynamic> toJson() => _$SchoolListToJson(this);
}

SchoolList _$SchoolListFromJson(Map<String, dynamic> json) => SchoolList(
  id: json['id'] as int?,
  text: json['text'] as String?,
);

Map<String, dynamic> _$SchoolListToJson(SchoolList instance) => <String, dynamic>{
  'id': instance.id,
  'text': instance.text,
};
