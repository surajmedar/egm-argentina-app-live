class StoreResponseModel {
  final StoreModel? storeModel;
  final bool? result;
  final String? message;

  StoreResponseModel(
      {this.storeModel,
        this.result,
        this.message});

  factory StoreResponseModel.fromJson(Map<String, dynamic> data) =>
      _$StoreResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$StoreResponseModelToJson(this);
}

StoreResponseModel _$StoreResponseModelFromJson(Map<String, dynamic> json) =>
    StoreResponseModel(
      storeModel: json['storeModel'] == null
          ? null
          : StoreModel.fromJson(json['storeModel'] as Map<String, dynamic>),
      result: json['result'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$StoreResponseModelToJson(StoreResponseModel instance) =>
    <String, dynamic>{
      'storeModel': instance.storeModel,
      'result': instance.result,
      'message': instance.message,
    };


class StoreModel {
  final int? catalogId;
  final int? bannerId;
  final int? storeId;
  final String? storeCode;
  final String? storeName;
  final String? description;
  final int? currencyId;
  final String? currencyCode;
  final String? currencySymbol;
  final bool? allowDonationCauses;

  StoreModel(
      {
        this.catalogId,
        this.bannerId,
        this.storeId,
        this.storeCode,
        this.storeName,
        this.description,
        this.currencyId,
        this.currencyCode,
        this.currencySymbol,
        this.allowDonationCauses,
      });

  factory StoreModel.fromJson(Map<String, dynamic> data) =>
      _$StoreModelFromJson(data);

  Map<String, dynamic> toJson() => _$StoreModelToJson(this);
}

StoreModel _$StoreModelFromJson(Map<String, dynamic> json) =>
    StoreModel(
      catalogId: json['catalogId'] as int?,
      bannerId: json['bannerId'] as int?,
      storeId: json['storeId'] as int?,
      storeCode: json['storeCode'] as String?,
      storeName: json['storeName'] as String?,
      description: json['description'] as String?,
      currencyId: json['currencyId'] as int?,
      currencyCode: json['currencyCode'] as String?,
      currencySymbol: json['currencySymbol'] as String?,
      allowDonationCauses: json['allowDonationCauses'] as bool?,
    );

Map<String, dynamic> _$StoreModelToJson(StoreModel instance) =>
    <String, dynamic>{
      'catalogId': instance.catalogId,
      'bannerId': instance.bannerId,
      'storeId': instance.storeId,
      'storeCode': instance.storeCode,
      'storeName': instance.storeName,
      'description': instance.description,
      'currencyId': instance.currencyId,
      'currencyCode': instance.currencyCode,
      'currencySymbol': instance.currencySymbol,
      'allowDonationCauses': instance.allowDonationCauses,
    };