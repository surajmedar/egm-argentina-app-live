class EventListResponseModel {
  final int? id;
  final String? message;
  final List<EventList>? eventList;

  EventListResponseModel({
    this.id,
    this.message,
    this.eventList,
  });

  factory EventListResponseModel.fromJson(Map<String, dynamic> data) =>
      _$EventListResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$EventListResponseModelToJson(this);
}

EventListResponseModel _$EventListResponseModelFromJson(
        Map<String, dynamic> json) =>
    EventListResponseModel(
      eventList: (json['list'] as List<dynamic>?)
          ?.map((e) => EventList.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: json['id'] as int?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$EventListResponseModelToJson(
        EventListResponseModel instance) =>
    <String, dynamic>{
      'list': instance.eventList?.map((e) => e.toJson()).toList(),
      'id': instance.id,
      'message': instance.message,
    };

class EventList {
  final int? id;
  final String? text;

  EventList({
    this.id,
    this.text,
  });

  factory EventList.fromJson(Map<String, dynamic> data) =>
      _$EventListFromJson(data);

  Map<String, dynamic> toJson() => _$EventListToJson(this);
}

EventList _$EventListFromJson(Map<String, dynamic> json) => EventList(
      id: json['id'] as int?,
      text: json['text'] as String?,
    );

Map<String, dynamic> _$EventListToJson(EventList instance) => <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
    };
