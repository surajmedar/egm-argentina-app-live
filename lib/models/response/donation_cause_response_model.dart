class DonationCauseResponseModel {
  List<DonationCauses>? donationCauses;
  final String? errorMessage;
  final int? id;
  final String? message;
  final bool? result;

  DonationCauseResponseModel(
      {this.donationCauses,
        this.errorMessage,
        this.id,
        this.message,
        this.result});

  factory DonationCauseResponseModel.fromJson(Map<String, dynamic> data) =>
      _$DonationCauseResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$DonationCauseResponseModelToJson(this);
}

DonationCauseResponseModel _$DonationCauseResponseModelFromJson(
    Map<String, dynamic> json) =>
    DonationCauseResponseModel(
      donationCauses: (json['list'] as List<dynamic>?)
          ?.map((e) => DonationCauses.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorMessage: json['errorMessage'] as String?,
      id: json['id'] as int?,
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$DonationCauseResponseModelToJson(
    DonationCauseResponseModel instance) =>
    <String, dynamic>{
      'donationCauses': instance.donationCauses,
      'errorMessage': instance.errorMessage,
      'message': instance.message,
      'id': instance.id,
      'result': instance.result,
    };


class DonationCauses {
  final int? id;
  final String? title;

  DonationCauses({
    this.id,
    this.title,
  });

  factory DonationCauses.fromJson(Map<String, dynamic> data) =>
      _$DonationCausesFromJson(data);

  Map<String, dynamic> toJson() => _$DonationCausesToJson(this);
}

DonationCauses _$DonationCausesFromJson(Map<String, dynamic> json) => DonationCauses(
    id: json['id'] as int?,
    title: json['text'] as String?,

);

Map<String, dynamic> _$DonationCausesToJson(DonationCauses instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.title,
    };
