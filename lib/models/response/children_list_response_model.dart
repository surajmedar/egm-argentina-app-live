class ChildrenListResponseModel {
  final int? id;
  final String? message;
  final List<ChildrenList>? childrenList;

  ChildrenListResponseModel({
    this.id,
    this.message,
    this.childrenList,
  });

  factory ChildrenListResponseModel.fromJson(Map<String, dynamic> data) =>
      _$ChildrenListResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$ChildrenListResponseModelToJson(this);
}

ChildrenListResponseModel _$ChildrenListResponseModelFromJson(
    Map<String, dynamic> json) =>
    ChildrenListResponseModel(
      childrenList: (json['list'] as List<dynamic>?)
          ?.map((e) => ChildrenList.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: json['id'] as int?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ChildrenListResponseModelToJson(
    ChildrenListResponseModel instance) =>
    <String, dynamic>{
      'list': instance.childrenList?.map((e) => e.toJson()).toList(),
      'id': instance.id,
      'message': instance.message,
    };

class ChildrenList {
  final int? id;
  final String? text;

  ChildrenList({
    this.id,
    this.text,
  });

  factory ChildrenList.fromJson(Map<String, dynamic> data) =>
      _$ChildrenListFromJson(data);

  Map<String, dynamic> toJson() => _$ChildrenListToJson(this);
}

ChildrenList _$ChildrenListFromJson(Map<String, dynamic> json) => ChildrenList(
  id: json['id'] as int?,
  text: json['text'] as String?,
);

Map<String, dynamic> _$ChildrenListToJson(ChildrenList instance) => <String, dynamic>{
  'id': instance.id,
  'text': instance.text,
};
