class ContributeResponseModel {
  final ContributeModel? contributeModel;

  ContributeResponseModel(
      {
        this.contributeModel,
      });

  factory ContributeResponseModel.fromJson(Map<String, dynamic> data) =>
      _$ContributeResponseFromJson(data);

  Map<String, dynamic> toJson() => _$ContributeResponseToJson(this);
}

ContributeResponseModel _$ContributeResponseFromJson(Map<String, dynamic> json) =>
    ContributeResponseModel(
      contributeModel: json['contributeList'] == null
          ? null
          : ContributeModel.fromJson(json['contributeList'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ContributeResponseToJson(ContributeResponseModel instance) =>
    <String, dynamic>{
      'contributeList': instance.contributeModel,
    };

class ContributeModel {
  final List<ContributeList>? contributeList;
  ContributeModel({this.contributeList});

  factory ContributeModel.fromJson(Map<String, dynamic> data) =>
      _$ContributeModelFromJson(data);

  Map<String, dynamic> toJson() => _$ContributeModelToJson(this);
}

ContributeModel _$ContributeModelFromJson(Map<String, dynamic> json) =>
    ContributeModel(
      contributeList: (json['contributeList'] as List<dynamic>?)
          ?.map((e) => ContributeList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ContributeModelToJson(ContributeModel instance) =>
    <String, dynamic>{
      'contributeList': instance.contributeList?.map((e) => e.toJson()).toList(),
    };

class ContributeList {
  final int? contributeId;
  final int? customerId;
  final String? contributeRequestNumber;
  final String? name;
  final String? email;
  final String? countryPhoneCode;
  final String? contactNumber;
  final String? address;
  final String? churchName;
  final bool? asPublishedAuthor;
  final bool? asVolunteer;
  final String? volunteerDescription;
  final String? publisherDescription;
  final String? formatedCreatedDate;
  final String? formatedModifiedDate;

  ContributeList({
    this.contributeId,
    this.customerId,
    this.contributeRequestNumber,
    this.name,
    this.email,
    this.countryPhoneCode,
    this.contactNumber,
    this.address,
    this.churchName,
    this.asPublishedAuthor,
    this.asVolunteer,
    this.volunteerDescription,
    this.publisherDescription,
    this.formatedCreatedDate,
    this.formatedModifiedDate,
  });

  factory ContributeList.fromJson(Map<String, dynamic> data) =>
      _$ContributeListFromJson(data);

  Map<String, dynamic> toJson() => _$ContributeListToJson(this);
}

ContributeList _$ContributeListFromJson(Map<String, dynamic> json) =>
    ContributeList(
      contributeId: json['contributeId'] as int?,
      customerId: json['customerId'] as int?,
      contributeRequestNumber: json['contributeRequestNumber'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      countryPhoneCode: json['countryPhoneCode'] as String?,
      contactNumber: json['contactNumber'] as String?,
      address: json['address'] as String?,
      churchName: json['churchName'] as String?,
      asPublishedAuthor: json['asPublishedAuthor'] as bool?,
      asVolunteer: json['asVolunteer'] as bool?,
      volunteerDescription: json['volunteerDescription'] as String?,
      publisherDescription: json['publisherDescription'] as String?,
      formatedCreatedDate: json['formatedCreatedDate'] as String?,
      formatedModifiedDate: json['formatedModifiedDate'] as String?,
    );

Map<String, dynamic> _$ContributeListToJson(ContributeList instance) =>
    <String, dynamic>{
      'contributeId': instance.contributeId,
      'customerId': instance.customerId,
      'contributeRequestNumber': instance.contributeRequestNumber,
      'name': instance.name,
      'email': instance.email,
      'countryPhoneCode': instance.countryPhoneCode,
      'contactNumber': instance.contactNumber,
      'address': instance.address,
      'churchName': instance.churchName,
      'asPublishedAuthor': instance.asPublishedAuthor,
      'asVolunteer': instance.asVolunteer,
      'volunteerDescription': instance.volunteerDescription,
      'publisherDescription': instance.publisherDescription,
      'formatedCreatedDate': instance.formatedCreatedDate,
      'formatedModifiedDate': instance.formatedModifiedDate,
    };