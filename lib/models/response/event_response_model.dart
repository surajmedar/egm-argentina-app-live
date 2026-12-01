class EventResponseModel {
  final EventList? eventList;
  final String? message;
  final bool? result;

  EventResponseModel(
      {
        this.eventList,
        this.message,
        this.result
      });

  factory EventResponseModel.fromJson(Map<String, dynamic> data) =>
      _$EventResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$EventResponseModelToJson(this);
}

EventResponseModel _$EventResponseModelFromJson(Map<String, dynamic> json) =>
    EventResponseModel(
      eventList: json['eventList'] == null
          ? null
          : EventList.fromJson(json['eventList'] as Map<String, dynamic>),
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$EventResponseModelToJson(EventResponseModel instance) =>
    <String, dynamic>{
      'eventList': instance.eventList,
      'message': instance.message,
      'result': instance.result,
    };

class EventList {
  final List<ListOfEvent>? eventList;
  EventList({this.eventList});

  factory EventList.fromJson(Map<String, dynamic> data) =>
      _$EventListFromJson(data);

  Map<String, dynamic> toJson() => _$EventListToJson(this);
}

EventList _$EventListFromJson(Map<String, dynamic> json) =>
    EventList(
      eventList: (json['eventList'] as List<dynamic>?)
          ?.map((e) => ListOfEvent.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$EventListToJson(EventList instance) =>
    <String, dynamic>{
      'eventList': instance.eventList?.map((e) => e.toJson()).toList(),
    };

class ListOfEvent {
  final int? eventId;
  final String? eventTitle;
  final String? eventDescription;
  final String? eventModules;
  final String? eventObjective;
  final int? duration;
  final double? price;
  final String? eventTime;
  final bool? isActive;

  ListOfEvent({
    this.eventId,
    this.eventTitle,
    this.eventDescription,
    this.eventModules,
    this.eventObjective,
    this.duration,
    this.price,
    this.eventTime,
    this.isActive,
  });

  factory ListOfEvent.fromJson(Map<String, dynamic> data) =>
      _$ListOfEventFromJson(data);

  Map<String, dynamic> toJson() => _$ListOfEventToJson(this);
}

ListOfEvent _$ListOfEventFromJson(Map<String, dynamic> json) =>
    ListOfEvent(
      eventId: json['eventId'] as int?,
      eventTitle: json['eventTitle'] as String?,
      eventDescription: json['eventDescription'] as String?,
      eventModules: json['eventModules'] as String?,
      eventObjective: json['eventObjective'] as String?,
      duration: json['duration'] as int?,
      price: json['price'] as double?,
      eventTime: json['eventTime'] as String?,
      isActive: json['isActive'] as bool?,
    );

Map<String, dynamic> _$ListOfEventToJson(ListOfEvent instance) =>
    <String, dynamic>{
      'eventId': instance.eventId,
      'eventTitle': instance.eventTitle,
      'eventDescription': instance.eventDescription,
      'eventModules': instance.eventModules,
      'eventObjective': instance.eventObjective,
      'duration': instance.duration,
      'price': instance.price,
      'eventTime': instance.eventTime,
      'isActive': instance.isActive,
    };

