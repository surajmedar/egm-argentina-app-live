class CourseRequestModel {
  final bool? isSearch;
  final int? pageSize;
  final int? pageIndex;
  final String? sortColumn;
  final String? sortOrder;
  final Where? where;

  CourseRequestModel({
    this.isSearch,
    this.pageSize,
    this.pageIndex,
    this.sortColumn,
    this.sortOrder,
    this.where,
  });

  factory CourseRequestModel.fromJson(Map<String, dynamic> data) =>
      _$CourseRequestModelFromJson(data);

  Map<String, dynamic> toJson() => _$CourseRequestModelToJson(this);
}

CourseRequestModel _$CourseRequestModelFromJson(
    Map<String, dynamic> json) =>
    CourseRequestModel(
      isSearch: json['IsSearch'] as bool?,
      pageSize: json['PageSize'] as int?,
      pageIndex: json['PageIndex'] as int?,
      sortColumn: json['SortColumn'] as String?,
      sortOrder: json['SortOrder'] as String?,
      where: json['Where'] == null
          ? null : Where.fromJson(json['Where'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CourseRequestModelToJson(
    CourseRequestModel instance) =>
    <String, dynamic>{
      'IsSearch': instance.isSearch,
      'PageSize': instance.pageSize,
      'PageIndex': instance.pageIndex,
      'SortColumn': instance.sortColumn,
      'SortOrder': instance.sortOrder,
      'Where': instance.where,
    };


class Where {
  final String? groupOp;
  final List<Rules>? rules;

  Where({
    this.groupOp,
    this.rules
  });

  factory Where.fromJson(Map<String, dynamic> data) =>
      _$WhereFromJson(data);

  Map<String, dynamic> toJson() => _$WhereToJson(this);
}

Where _$WhereFromJson(
    Map<String, dynamic> json) =>
    Where(
      groupOp: json['groupOp'] as String?,
      rules: (json['rules'] as List<dynamic>?)
          ?.map((e) => Rules.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$WhereToJson(
    Where instance) =>
    <String, dynamic>{
      'groupOp': instance.groupOp,
      'rules': instance.rules
    };

class Rules {
  final String? field;
  final String? op;
  final String? data;

  Rules({
    this.field, this.op, this.data,
  });

  factory Rules.fromJson(Map<String, dynamic> data) =>
      _$RulesFromJson(data);

  Map<String, dynamic> toJson() => _$RulesToJson(this);
}

Rules _$RulesFromJson(
    Map<String, dynamic> json) =>
    Rules(
      field: json['field'] as String?,
      op: json['op'] as String?,
      data: json['data'] as String?,
    );

Map<String, dynamic> _$RulesToJson(
    Rules instance) =>
    <String, dynamic>{
      'field': instance.field,
      'op': instance.op,
      'data': instance.data,
    };