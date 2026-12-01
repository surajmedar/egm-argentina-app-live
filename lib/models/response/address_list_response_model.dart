class AddressListResponseModel {
  final int? id;
  final String? message;
  final List<AddressList>? addressList;

  AddressListResponseModel({
    this.id, this.message, this.addressList,
  });

  factory AddressListResponseModel.fromJson(Map<String, dynamic> data) =>
      _$AddressListResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$AddressListResponseModelToJson(this);
}

AddressListResponseModel _$AddressListResponseModelFromJson(Map<String, dynamic> json) =>
    AddressListResponseModel(
      addressList: (json['list'] as List<dynamic>?)
          ?.map((e) => AddressList.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: json['id'] as int?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$AddressListResponseModelToJson(AddressListResponseModel instance) =>
    <String, dynamic>{
      'list': instance.addressList?.map((e) => e.toJson()).toList(),
      'id': instance.id,
      'message': instance.message,
    };

class AddressList {
  final int? id;
  final String? text;

  AddressList(
      {
        this.id,
        this.text,
      });

  factory AddressList.fromJson(Map<String, dynamic> data) =>
      _$AddListFromJson(data);

  Map<String, dynamic> toJson() => _$AddListToJson(this);
}

AddressList _$AddListFromJson(Map<String, dynamic> json) =>
    AddressList(
      id: json['id'] as int?,
      text: json['text'] as String?,
    );

Map<String, dynamic> _$AddListToJson(AddressList instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
    };