class SaveEventRequestModel {
  final int? eventRequestId;
  final int? userId;
  final String? eventRequestCode;
  final int? eventId;
  final String? name;
  final String? email;
  final String? countryPhoneCode;
  final String? contactNumber;
  final String? churchName;
  final String? comments;
  final int? eventRequestStatusId;
  final int? workWithGroupOfChildrenId;
  final int? experienceId;

  SaveEventRequestModel({
    this.eventRequestId,
    this.userId,
    this.eventRequestCode,
    this.eventId,
    this.name,
    this.email,
    this.countryPhoneCode,
    this.contactNumber,
    this.churchName,
    this.comments,
    this.eventRequestStatusId,
    this.workWithGroupOfChildrenId,
    this.experienceId,
  });

  factory SaveEventRequestModel.fromJson(Map<String, dynamic> data) =>
      _$SaveEventRequestModelFromJson(data);

  Map<String, dynamic> toJson() => _$SaveEventRequestModelToJson(this);
}

SaveEventRequestModel _$SaveEventRequestModelFromJson(
    Map<String, dynamic> json) =>
    SaveEventRequestModel(
      eventRequestId: json['EventRequestId'] as int?,
      userId: json['UserId'] as int?,
      eventRequestCode: json['EventRequestCode'] as String?,
      eventId: json['EventId'] as int?,
      name: json['Name'] as String?,
      email: json['Email'] as String?,
      countryPhoneCode: json['CountryPhoneCode'] as String?,
      contactNumber: json['ContactNumber'] as String?,
      churchName: json['ChurchName'] as String?,
      comments: json['Comments'] as String?,
      eventRequestStatusId: json['EventRequestStatusId'] as int?,
      workWithGroupOfChildrenId: json['WorkWithGroupOfChildrenId'] as int?,
      experienceId: json['ExperienceId'] as int?,
    );

Map<String, dynamic> _$SaveEventRequestModelToJson(
    SaveEventRequestModel instance) =>
    <String, dynamic>{
      'EventRequestId': instance.eventRequestId,
      'UserId': instance.userId,
      'EventRequestCode': instance.eventRequestCode,
      'EventId': instance.eventId,
      'Name': instance.name,
      'Email': instance.email,
      'CountryPhoneCode': instance.countryPhoneCode,
      'ContactNumber': instance.contactNumber,
      'ChurchName': instance.churchName,
      'Comments': instance.comments,
      'EventRequestStatusId': instance.eventRequestStatusId,
      'WorkWithGroupOfChildrenId': instance.workWithGroupOfChildrenId,
      'ExperienceId': instance.experienceId,
    };