class RegisteredEventListResponseModel {
  RegistrationEventListModel? registeredEventsListModel;
  String? errorCode;
  String? errorMessage;
  bool? result;
  int? id;
  String? message;

  RegisteredEventListResponseModel(
      {this.registeredEventsListModel,
        this.errorCode,
        this.errorMessage,
        this.result,
        this.id,
        this.message,});

  RegisteredEventListResponseModel.fromJson(Map<String, dynamic> json) {
    registeredEventsListModel = json['eventRegistrationList'] != null
        ? RegistrationEventListModel.fromJson(json['eventRegistrationList'])
        : null;
    errorCode = json['errorCode'];
    errorMessage = json['errorMessage'];
    result = json['result'];
    id = json['id'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (registeredEventsListModel != null) {
      data['eventRegistrationList'] = registeredEventsListModel!.toJson();
    }
    data['errorCode'] = errorCode;
    data['errorMessage'] = errorMessage;
    data['result'] = result;
    data['id'] = id;
    data['message'] = message;
    return data;
  }
}

class RegistrationEventListModel {
  List<RegisteredEventsList>? registeredEventsList;
  int? id;
  String? message;

  RegistrationEventListModel(
      {this.registeredEventsList,
        this.id,
        this.message});

  RegistrationEventListModel.fromJson(Map<String, dynamic> json) {
    if (json['eventRegistrationList'] != null) {
      registeredEventsList = <RegisteredEventsList>[];
      json['eventRegistrationList'].forEach((v) {
        registeredEventsList!.add(RegisteredEventsList.fromJson(v));
      });
    }
    id = json['id'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (registeredEventsList != null) {
      data['eventRegistrationList'] = registeredEventsList!.map((v) => v.toJson()).toList();
    }
    data['id'] = id;
    data['message'] = message;
    return data;
  }
}

class RegisteredEventsList {
  int? eventId;
  String? eventName;
  int? userId;
  String? fullName;
  String? email;
  String? address;
  String? countryPhoneCode;
  String? contactNumber;
  int? numberOfChilderCare;
  String? pastorFullName;
  String? pastorEmail;
  String? pastorCountryPhoneCode;
  String? pastorContactNumber;
  String? pastorAddress;
  int? registrationQuantity;
  double? eventPrice;
  double? totalPrice;
  int? paymentStatusId;
  int? registrationStatusId;
  String? registrationStatus;
  String? receiptNumber;
  String? eventStartDate;
  String? eventEndDate;
  int? id;
  String? message;
  int? statusId;


  RegisteredEventsList(
      {this.eventId,
        this.eventName,
        this.userId,
        this.fullName,
        this.email,
        this.address,
        this.countryPhoneCode,
        this.contactNumber,
        this.numberOfChilderCare,
        this.pastorFullName,
        this.pastorEmail,
        this.pastorCountryPhoneCode,
        this.pastorContactNumber,
        this.pastorAddress,
        this.registrationQuantity,
        this.eventPrice,
        this.totalPrice,
        this.paymentStatusId,
        this.registrationStatusId,
        this.registrationStatus,
        this.receiptNumber,
        this.eventStartDate,
        this.eventEndDate,
        this.id,
        this.message,
        this.statusId});

  RegisteredEventsList.fromJson(Map<String, dynamic> json) {
    eventId = json['eventId'];
    eventName = json['eventName'];
    userId = json['userId'];
    fullName = json['fullName'];
    email = json['email'];
    address = json['address'];
    countryPhoneCode = json['countryPhoneCode'];
    contactNumber = json['contactNumber'];
    numberOfChilderCare = json['numberOfChilderCare'];
    pastorFullName = json['pastorFullName'];
    pastorEmail = json['pastorEmail'];
    pastorCountryPhoneCode = json['pastorCountryPhoneCode'];
    pastorContactNumber = json['pastorContactNumber'];
    pastorAddress = json['pastorAddress'];
    registrationQuantity = json['registrationQuantity'];
    eventPrice = json['eventPrice'];
    totalPrice = json['totalPrice'];
    paymentStatusId = json['paymentStatusId'];
    registrationStatusId = json['registrationStatusId'];
    registrationStatus = json['registrationStatus'];
    receiptNumber = json['receiptNumber'];
    eventStartDate = json['eventStartDate'];
    eventEndDate = json['eventEndDate'];
    id = json['id'];
    message = json['message'];
    statusId = json['statusId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['eventId'] = eventId;
    data['eventName'] = eventName;
    data['userId'] = userId;
    data['fullName'] = fullName;
    data['email'] = email;
    data['address'] = address;
    data['countryPhoneCode'] = countryPhoneCode;
    data['contactNumber'] = contactNumber;
    data['numberOfChilderCare'] = numberOfChilderCare;
    data['pastorFullName'] = pastorFullName;
    data['pastorEmail'] = pastorEmail;
    data['pastorCountryPhoneCode'] = pastorCountryPhoneCode;
    data['pastorContactNumber'] = pastorContactNumber;
    data['pastorAddress'] = pastorAddress;
    data['registrationQuantity'] = registrationQuantity;
    data['eventPrice'] = eventPrice;
    data['totalPrice'] = totalPrice;
    data['paymentStatusId'] = paymentStatusId;
    data['registrationStatusId'] = registrationStatusId;
    data['registrationStatus'] = registrationStatus;
    data['receiptNumber'] = receiptNumber;
    data['eventStartDate'] = eventStartDate;
    data['eventEndDate'] = eventEndDate;
    data['id'] = id;
    data['message'] = message;
    data['statusId'] = statusId;
    return data;
  }
}
