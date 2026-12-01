class AmountResponseModel {
  final List<AmountList>? amountList;
  final String? message;

  AmountResponseModel(
      {
        this.amountList,
        this.message,
      });

  factory AmountResponseModel.fromJson(Map<String, dynamic> data) =>
      _$AmountResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$AmountResponseModelToJson(this);
}

AmountResponseModel _$AmountResponseModelFromJson(Map<String, dynamic> json) =>
    AmountResponseModel(
      amountList: (json['list'] as List<dynamic>?)
          ?.map((e) => AmountList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AmountResponseModelToJson(AmountResponseModel instance) =>
    <String, dynamic>{
      'list ': instance.amountList ?.map((e) => e.toJson()).toList(),
    };

class AmountList {
  final int? id;
  final String? text;

  AmountList(
      {
        this.id,
        this.text,
      });

  factory AmountList.fromJson(Map<String, dynamic> data) =>
      _$AmountListFromJson(data);

  Map<String, dynamic> toJson() => _$AmountListToJson(this);
}

AmountList _$AmountListFromJson(Map<String, dynamic> json) =>
    AmountList(
      id: json['id'] as int?,
      text: json['text'] as String?,
    );

Map<String, dynamic> _$AmountListToJson(AmountList instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
    };