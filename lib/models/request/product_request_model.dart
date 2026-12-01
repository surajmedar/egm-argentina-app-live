class ProductRequestModel {
  final String? isSearch;
  final String? pageSize;
  final String? pageIndex;
  final String? sortColumn;
  final String? sortOrder;
  final Where? where;

  ProductRequestModel({
    this.isSearch,
    this.pageSize,
    this.pageIndex,
    this.sortColumn,
    this.sortOrder,
    this.where,
});

  factory ProductRequestModel.fromJson(Map<String, dynamic> data) =>
      _$ProductRequestModelFromJson(data);

  Map<String, dynamic> toJson() => _$ProductRequestModelToJson(this);
}

ProductRequestModel _$ProductRequestModelFromJson(
    Map<String, dynamic> json) =>
    ProductRequestModel(
      isSearch: json['IsSearch'] as String?,
      pageSize: json['PageSize'] as String?,
      pageIndex: json['PageIndex'] as String?,
      sortColumn: json['SortColumn'] as String?,
      sortOrder: json['SortOrder'] as String?,
      where: json['Where'] == null
          ? null : Where.fromJson(json['Where'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProductRequestModelToJson(
    ProductRequestModel instance) =>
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

