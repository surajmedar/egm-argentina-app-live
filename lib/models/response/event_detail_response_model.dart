class EventStoreResponseModel {
  final StoreEventDetails? storeEventDetails;
  final bool? result;
  final String? message;

  EventStoreResponseModel(
      {this.storeEventDetails,
        this.result,
        this.message});

  factory EventStoreResponseModel.fromJson(Map<String, dynamic> data) =>
      _$EventStoreResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$EventStoreResponseModelToJson(this);
}

EventStoreResponseModel _$EventStoreResponseModelFromJson(Map<String, dynamic> json) =>
    EventStoreResponseModel(
      storeEventDetails: json['storeEventDetails'] == null
          ? null
          : StoreEventDetails.fromJson(json['storeEventDetails'] as Map<String, dynamic>),
      result: json['result'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$EventStoreResponseModelToJson(EventStoreResponseModel instance) =>
    <String, dynamic>{
      'storeEventDetails': instance.storeEventDetails,
      'result': instance.result,
      'message': instance.message,
    };


class StoreEventDetails {
  final int? storeId;
  final double? sessionCount;
  final double? teacherCount;
  final double? trainerCount;
  final double? satisfactionRate;

  StoreEventDetails(
      {
        this.storeId,
        this.sessionCount,
        this.teacherCount,
        this.trainerCount,
        this.satisfactionRate,
      });

  factory StoreEventDetails.fromJson(Map<String, dynamic> data) =>
      _$StoreEventDetailsFromJson(data);

  Map<String, dynamic> toJson() => _$StoreEventDetailsToJson(this);
}

StoreEventDetails _$StoreEventDetailsFromJson(Map<String, dynamic> json) =>
    StoreEventDetails(
      storeId: json['storeId'] as int?,
      sessionCount: json['sessionCount'] as double?,
      teacherCount: json['teacherCount'] as double?,
      trainerCount: json['trainerCount'] as double?,
      satisfactionRate: json['satisfactionRate'] as double?,
    );

Map<String, dynamic> _$StoreEventDetailsToJson(StoreEventDetails instance) =>
    <String, dynamic>{
      'storeId': instance.storeId,
      'sessionCount': instance.sessionCount,
      'teacherCount': instance.teacherCount,
      'trainerCount': instance.trainerCount,
      'satisfactionRate': instance.satisfactionRate,
    };