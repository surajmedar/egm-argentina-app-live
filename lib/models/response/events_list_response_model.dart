class EventsListResponseModel {
  EventList? eventList;
  String? errorCode;
  String? errorMessage;
  bool? result;
  int? id;
  String? message;

  EventsListResponseModel(
      {this.eventList,
        this.errorCode,
        this.errorMessage,
        this.result,
        this.id,
        this.message,});

  EventsListResponseModel.fromJson(Map<String, dynamic> json) {
    eventList = json['eventList'] != null
        ? EventList.fromJson(json['eventList'])
        : null;
    errorCode = json['errorCode'];
    errorMessage = json['errorMessage'];
    result = json['result'];
    id = json['id'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (eventList != null) {
      data['eventList'] = eventList!.toJson();
    }
    data['errorCode'] = errorCode;
    data['errorMessage'] = errorMessage;
    data['result'] = result;
    data['id'] = id;
    data['message'] = message;
    return data;
  }
}

class EventList {
  List<EventsList>? eventList;
  int? id;
  String? message;

  EventList(
      {this.eventList,
        this.id,
        this.message});

  EventList.fromJson(Map<String, dynamic> json) {
    if (json['eventList'] != null) {
      eventList = <EventsList>[];
      json['eventList'].forEach((v) {
        eventList!.add(EventsList.fromJson(v));
      });
    }
    id = json['id'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (eventList != null) {
      data['eventList'] = eventList!.map((v) => v.toJson()).toList();
    }
    data['id'] = id;
    data['message'] = message;
    return data;
  }
}

class EventsList {
  int? eventId;
  int? mediaId;
  String? eventTitle;
  String? eventDescription;
  String? eventStartDate;
  String? eventEndDate;
  String? eventRegistrationEndDate;
  bool? isLimitedSeatEvent;
  int? eventCapacity;
  bool? isPaidEvent;
  double? price;
  bool? isActive;
  String? mediaUniqueName;
  String? mediaPath;
  int? availableSeats;

  EventsList(
      {this.eventId,
        this.mediaId,
        this.eventTitle,
        this.eventDescription,
        this.eventStartDate,
        this.eventEndDate,
        this.eventRegistrationEndDate,
        this.isLimitedSeatEvent,
        this.eventCapacity,
        this.isPaidEvent,
        this.price,
        this.isActive,
        this.mediaUniqueName,
        this.mediaPath,
        this.availableSeats});

  EventsList.fromJson(Map<String, dynamic> json) {
    eventId = json['eventId'];
    mediaId = json['mediaId'];
    eventTitle = json['eventTitle'];
    eventDescription = json['eventDescription'];
    eventStartDate = json['eventStartDate'];
    eventEndDate = json['eventEndDate'];
    eventRegistrationEndDate = json['eventRegistrationEndDate'];
    isLimitedSeatEvent = json['isLimitedSeatEvent'];
    eventCapacity = json['eventCapacity'];
    isPaidEvent = json['isPaidEvent'];
    price = json['price'];
    isActive = json['isActive'];
    mediaUniqueName = json['mediaUniqueName'];
    mediaPath = json['mediaPath'];
    availableSeats = json['availableSeats'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['eventId'] = eventId;
    data['mediaId'] = mediaId;
    data['eventTitle'] = eventTitle;
    data['eventDescription'] = eventDescription;
    data['eventStartDate'] = eventStartDate;
    data['eventEndDate'] = eventEndDate;
    data['eventRegistrationEndDate'] = eventRegistrationEndDate;
    data['isLimitedSeatEvent'] = isLimitedSeatEvent;
    data['eventCapacity'] = eventCapacity;
    data['isPaidEvent'] = isPaidEvent;
    data['price'] = price;
    data['isActive'] = isActive;
    data['mediaUniqueName'] = mediaUniqueName;
    data['mediaPath'] = mediaPath;
    data['availableSeats'] = availableSeats;
    return data;
  }
}
