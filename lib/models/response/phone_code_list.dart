class PhoneCodeResponseModel {
  final List<PhoneCodeList>? phoneCodeList;

  PhoneCodeResponseModel({
    this.phoneCodeList,
  });

  factory PhoneCodeResponseModel.fromJson(Map<String, dynamic> data) =>
      _$PhoneCodeResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$PhoneCodeResponseModelToJson(this);
}

PhoneCodeResponseModel _$PhoneCodeResponseModelFromJson(
    Map<String, dynamic> json) =>
    PhoneCodeResponseModel(
      phoneCodeList: (json['list'] as List<dynamic>?)
          ?.map((e) => PhoneCodeList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PhoneCodeResponseModelToJson(
    PhoneCodeResponseModel instance) =>
    <String, dynamic>{
      'list': instance.phoneCodeList?.map((e) => e.toJson()).toList(),
    };

class PhoneCodeList {
  final String? id;
  final String? text;

  PhoneCodeList({
    this.id,
    this.text,
  });

  factory PhoneCodeList.fromJson(Map<String, dynamic> data) =>
      _$PhoneCodeListFromJson(data);

  Map<String, dynamic> toJson() => _$PhoneCodeListToJson(this);
}

PhoneCodeList _$PhoneCodeListFromJson(Map<String, dynamic> json) => PhoneCodeList(
  id: json['id'] as String?,
  text: json['text'] as String?,
);

Map<String, dynamic> _$PhoneCodeListToJson(PhoneCodeList instance) => <String, dynamic>{
  'id': instance.id,
  'text': instance.text,
};