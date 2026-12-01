class SaveContributeRequestModel {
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

  SaveContributeRequestModel({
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
  });

  factory SaveContributeRequestModel.fromJson(Map<String, dynamic> data) =>
      _$SaveContributeRequestModelFromJson(data);

  Map<String, dynamic> toJson() => _$SaveContributeRequestModelToJson(this);
}

SaveContributeRequestModel _$SaveContributeRequestModelFromJson(
    Map<String, dynamic> json) =>
    SaveContributeRequestModel(
      contributeId: json['ContributeId'] as int?,
      customerId: json['CustomerId'] as int?,
      contributeRequestNumber: json['ContributeRequestNumber'] as String?,
      name: json['Name'] as String?,
      email: json['Email'] as String?,
      countryPhoneCode: json['CountryPhoneCode'] as String?,
      contactNumber: json['ContactNumber'] as String?,
      address: json['Address'] as String?,
      churchName: json['ChurchName'] as String?,
      asPublishedAuthor: json['AsPublishedAuthor'] as bool?,
      asVolunteer: json['AsVolunteer'] as bool?,
      volunteerDescription: json['VolunteerDescription'] as String?,
      publisherDescription: json['PublisherDescription'] as String?,
    );

Map<String, dynamic> _$SaveContributeRequestModelToJson(
    SaveContributeRequestModel instance) =>
    <String, dynamic>{
      'ContributeId': instance.contributeId,
      'CustomerId': instance.customerId,
      'ContributeRequestNumber': instance.contributeRequestNumber,
      'Name': instance.name,
      'Email': instance.email,
      'CountryPhoneCode': instance.countryPhoneCode,
      'ContactNumber': instance.contactNumber,
      'Address': instance.address,
      'ChurchName': instance.churchName,
      'AsPublishedAuthor': instance.asPublishedAuthor,
      'AsVolunteer': instance.asVolunteer,
      'VolunteerDescription': instance.volunteerDescription,
      'PublisherDescription': instance.publisherDescription,
    };