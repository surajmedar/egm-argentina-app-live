import 'package:egmfoundation/models/request/product_request_model.dart';

class DonationRequestModel {
  final bool? isSearch;
  final String? pageSize;
  final String? pageIndex;
  final String? sortColumn;
  final String? sortOrder;
  final Where? where;

  DonationRequestModel({
    this.isSearch,
    this.pageSize,
    this.pageIndex,
    this.sortColumn,
    this.sortOrder,
    this.where,
  });

  factory DonationRequestModel.fromJson(Map<String, dynamic> data) =>
      _$ProductRequestModelFromJson(data);

  Map<String, dynamic> toJson() => _$ProductRequestModelToJson(this);
}

DonationRequestModel _$ProductRequestModelFromJson(
    Map<String, dynamic> json) =>
    DonationRequestModel(
      isSearch: json['IsSearch'] as bool?,
      pageSize: json['PageSize'] as String?,
      pageIndex: json['PageIndex'] as String?,
      sortColumn: json['SortColumn'] as String?,
      sortOrder: json['SortOrder'] as String?,
      where: json['Where'] == null
          ? null : Where.fromJson(json['Where'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProductRequestModelToJson(
    DonationRequestModel instance) =>
    <String, dynamic>{
      'IsSearch': instance.isSearch,
      'PageSize': instance.pageSize,
      'PageIndex': instance.pageIndex,
      'SortColumn': instance.sortColumn,
      'SortOrder': instance.sortOrder,
      'Where': instance.where,
    };



