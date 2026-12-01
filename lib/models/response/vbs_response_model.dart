
class VbsResponseModel {
  final VbsModel? vbsModel;
  final bool? result;
  final String? message;

  VbsResponseModel(
      {this.vbsModel,
        this.result,
        this.message});

  factory VbsResponseModel.fromJson(Map<String, dynamic> data) =>
      _$VbsResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$VbsResponseModelToJson(this);
}

VbsResponseModel _$VbsResponseModelFromJson(Map<String, dynamic> json) =>
    VbsResponseModel(
      vbsModel: json['vbsModel'] == null
          ? null
          : VbsModel.fromJson(json['vbsModel'] as Map<String, dynamic>),
      result: json['result'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$VbsResponseModelToJson(VbsResponseModel instance) =>
    <String, dynamic>{
      'vbsModel': instance.vbsModel,
      'result': instance.result,
      'message': instance.message,
    };


class VbsModel {
  final int? vbsId;
  final String? vbsCode;
  final int? storeId;
  final int? bannerId;
  final String? vbsTitle;
  final String? description;
  final int? productCategoryId;
  final bool? isActive;

  VbsModel({
        this.vbsId,
        this.vbsCode,
        this.storeId,
        this.bannerId,
        this.vbsTitle,
        this.description,
        this.productCategoryId,
        this.isActive,
      });

  factory VbsModel.fromJson(Map<String, dynamic> data) =>
      _$VbsModelFromJson(data);

  Map<String, dynamic> toJson() => _$VbsModelToJson(this);
}

VbsModel _$VbsModelFromJson(Map<String, dynamic> json) =>
    VbsModel(
      vbsId: json['vbsId'] as int?,
      vbsCode: json['vbsCode'] as String?,
      storeId: json['storeId'] as int?,
      bannerId: json['bannerId'] as int?,
      vbsTitle: json['vbsTitle'] as String?,
      description: json['description'] as String?,
      productCategoryId: json['productCategoryId'] as int?,
      isActive: json['isActive'] as bool?,
    );

Map<String, dynamic> _$VbsModelToJson(VbsModel instance) =>
    <String, dynamic>{
      'vbsId': instance.vbsId,
      'vbsCode': instance.vbsCode,
      'storeId': instance.storeId,
      'bannerId': instance.bannerId,
      'vbsTitle': instance.vbsTitle,
      'description': instance.description,
      'productCategoryId': instance.productCategoryId,
      'isActive': instance.isActive,
    };