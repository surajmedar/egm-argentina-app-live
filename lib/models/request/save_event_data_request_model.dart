class SaveEventDataRequestModel {
  final int id;
  final int eventId;
  final int userId;
  final String fullName;
  final String email;
  final String address;
  final String countryPhoneCode;
  final String contactNumber;
  final int numberOfChilderCare;
  final String pastorFullName;
  final String pastorEmail;
  final String pastorCountryPhoneCode;
  final String pastorContactNumber;
  final String pastorAddress;
  final int registrationQuantity;
  final double eventPrice;
  final double totalPrice;
  final int paymentStatusId;
  final int registrationStatusId;
  final String receiptNumber;
  final String participantJsonList;

  SaveEventDataRequestModel({
    required this.id,
    required this.eventId,
    required this.userId,
    required this.fullName,
    required this.email,
    required this.address,
    required this.countryPhoneCode,
    required this.contactNumber,
    required this.numberOfChilderCare,
    required this.pastorFullName,
    required this.pastorEmail,
    required this.pastorCountryPhoneCode,
    required this.pastorContactNumber,
    required this.pastorAddress,
    required this.registrationQuantity,
    required this.eventPrice,
    required this.totalPrice,
    required this.paymentStatusId,
    required this.registrationStatusId,
    required this.receiptNumber,
    required this.participantJsonList,
  });

  factory SaveEventDataRequestModel.fromJson(Map<String, dynamic> data) =>
      _$SaveEventDataRequestModelFromJson(data);

  Map<String, dynamic> toJson() => _$SaveEventDataRequestModelToJson(this);
}

SaveEventDataRequestModel _$SaveEventDataRequestModelFromJson(
  Map<String, dynamic> json,
) => SaveEventDataRequestModel(
  id: json['Id'] as int,
  eventId: json['EventId'] as int,
  userId: json['UserId'] as int,
  fullName: json['FullName'] as String,
  email: json['Email'] as String,
  address: json['Address'] as String,
  countryPhoneCode: json['CountryPhoneCode'] as String,
  contactNumber: json['ContactNumber'] as String,
  numberOfChilderCare: json['NumberOfChilderCare'] as int,
  pastorFullName: json['PastorFullName'] as String,
  pastorEmail: json['PastorEmail'] as String,
  pastorCountryPhoneCode: json['PastorCountryPhoneCode'] as String,
  pastorContactNumber: json['PastorContactNumber'] as String,
  pastorAddress: json['PastorAddress'] as String,
  registrationQuantity: json['RegistrationQuantity'] as int,
  eventPrice: json['EventPrice'] as double,
  totalPrice: json['TotalPrice'] as double,
  paymentStatusId: json['PaymentStatusId'] as int,
  registrationStatusId: json['RegistrationStatusId'] as int,
  receiptNumber: json['ReceiptNumber'] as String,
  participantJsonList: json['ParticipantJsonList'] as String,
);

Map<String, dynamic> _$SaveEventDataRequestModelToJson(
  SaveEventDataRequestModel instance,
) => <String, dynamic>{
  'Id': instance.id,
  'EventId': instance.eventId,
  'UserId': instance.userId,
  'FullName': instance.fullName,
  'Email': instance.email,
  'Address': instance.address,
  'CountryPhoneCode': instance.countryPhoneCode,
  'ContactNumber': instance.contactNumber,
  'NumberOfChilderCare': instance.numberOfChilderCare,
  'PastorFullName': instance.pastorFullName,
  'PastorEmail': instance.pastorEmail,
  'PastorCountryPhoneCode': instance.pastorCountryPhoneCode,
  'PastorContactNumber': instance.pastorContactNumber,
  'PastorAddress': instance.pastorAddress,
  'RegistrationQuantity': instance.registrationQuantity,
  'EventPrice': instance.eventPrice,
  'TotalPrice': instance.totalPrice,
  'PaymentStatusId': instance.paymentStatusId,
  'RegistrationStatusId': instance.registrationStatusId,
  'ReceiptNumber': instance.receiptNumber,
  'ParticipantJsonList': instance.participantJsonList,
};

class ParticipantJsonListModel {
  final int? participantId;
  final int? eventRegistrationId;
  final int? eventId;
  final String? fullName;
  final String? email;
  final String? address;
  final String? countryPhoneCode;
  final String? contactNumber;
  final int? dataProcess;

  ParticipantJsonListModel({
    this.participantId,
    this.eventRegistrationId,
    this.eventId,
    this.fullName,
    this.email,
    this.address,
    this.countryPhoneCode,
    this.contactNumber,
    this.dataProcess,
  });

  factory ParticipantJsonListModel.fromJson(Map<String, dynamic> data) =>
      _$ParticipantJsonListModelFromJson(data);

  Map<String, dynamic> toJson() => _$ParticipantJsonListModelToJson(this);
}

ParticipantJsonListModel _$ParticipantJsonListModelFromJson(
  Map<String, dynamic> json,
) => ParticipantJsonListModel(
  participantId: json['ParticipantId'] as int?,
  eventRegistrationId: json['EventRegistrationId'] as int?,
  eventId: json['EventId'] as int?,
  fullName: json['FullName'] as String?,
  email: json['Email'] as String?,
  address: json['Address'] as String?,
  countryPhoneCode: json['CountryPhoneCode'] as String?,
  contactNumber: json['ContactNumber'] as String?,
  dataProcess: json['DataProcess'] as int?,
);

Map<String, dynamic> _$ParticipantJsonListModelToJson(
  ParticipantJsonListModel instance,
) => <String, dynamic>{
  'ParticipantId': instance.participantId,
  'EventRegistrationId': instance.eventRegistrationId,
  'EventId': instance.eventId,
  'FullName': instance.fullName,
  'Email': instance.email,
  'Address': instance.address,
  'CountryPhoneCode': instance.countryPhoneCode,
  'ContactNumber': instance.contactNumber,
  'DataProcess': instance.dataProcess,
};
