class GetCurrencyResponseModel {
  final int? id;
  final String? message;
  final CurrencyListObject? currencyListObject;

  GetCurrencyResponseModel({
    this.id, this.message, this.currencyListObject,
  });

  factory GetCurrencyResponseModel.fromJson(Map<String, dynamic> data) =>
      _$GetCurrencyResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$GetCurrencyResponseModelToJson(this);
}

GetCurrencyResponseModel _$GetCurrencyResponseModelFromJson(Map<String, dynamic> json) =>
    GetCurrencyResponseModel(
      currencyListObject: json['currencyList'] == null
          ? null
          : CurrencyListObject.fromJson(json['currencyList'] as Map<String, dynamic>),
      id: json['id'] as int?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$GetCurrencyResponseModelToJson(GetCurrencyResponseModel instance) =>
    <String, dynamic>{
      'currencyList': instance.currencyListObject,
      'id': instance.id,
      'message': instance.message,
    };


class CurrencyListObject {
  final List<CurrencyList>? currencyList;

  CurrencyListObject(
      {
        this.currencyList,
      });

  factory CurrencyListObject.fromJson(Map<String, dynamic> data) =>
      _$CurrencyListObjectFromJson(data);

  Map<String, dynamic> toJson() => _$CurrencyListObjectToJson(this);
}

CurrencyListObject _$CurrencyListObjectFromJson(Map<String, dynamic> json) =>
    CurrencyListObject(
      currencyList: (json['currencyList'] as List<dynamic>?)
          ?.map((e) => CurrencyList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CurrencyListObjectToJson(CurrencyListObject instance) =>
    <String, dynamic>{
      'currencyList ': instance.currencyList ?.map((e) => e.toJson()).toList(),
    };

class CurrencyList {
  final int? currencyId;
  final String? currencyName;
  final String? currencyCode;
  final String? symbol;

  CurrencyList(
      {
        this.currencyId,
        this.currencyName,
        this.currencyCode,
        this.symbol,
      });

  factory CurrencyList.fromJson(Map<String, dynamic> data) =>
      _$CurrencyListFromJson(data);

  Map<String, dynamic> toJson() => _$CurrencyListToJson(this);
}

CurrencyList _$CurrencyListFromJson(Map<String, dynamic> json) =>
    CurrencyList(
      currencyId: json['currencyId'] as int?,
      currencyName: json['currencyName'] as String?,
      currencyCode: json['currencyCode'] as String?,
      symbol: json['symbol'] as String?,
    );

Map<String, dynamic> _$CurrencyListToJson(CurrencyList instance) =>
    <String, dynamic>{
      'currencyId': instance.currencyId,
      'currencyName': instance.currencyName,
      'currencyCode': instance.currencyCode,
      'symbol': instance.symbol,
    };