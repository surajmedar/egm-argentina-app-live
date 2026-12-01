import 'dart:convert';

class MenuListResponseModel {
  MenuListResponseModel({
      List<WebsiteMenuList>? websiteMenuList, 
      dynamic pageIndex, 
      dynamic pageSize, 
      dynamic totalPages, 
      dynamic totalResults, 
      dynamic errorCode, 
      dynamic errorMessage, 
      bool? result, 
      bool? hasError, 
      dynamic customModelState, 
      num? id, 
      dynamic message, 
      num? registerOrgId, 
      dynamic organizationName, 
      num? academicYearId, 
      dynamic academicYearName, 
      dynamic dataList, 
      bool? isEdit, 
      num? localeId, 
      num? createdBy, 
      dynamic createdByName, 
      String? createdDate, 
      num? modifiedBy, 
      dynamic modifiedByName, 
      String? modifiedDate, 
      String? formatedCreatedDate, 
      String? formatedModifiedDate, 
      num? statusId, 
      dynamic statusName,}){
    _websiteMenuList = websiteMenuList;
    _pageIndex = pageIndex;
    _pageSize = pageSize;
    _totalPages = totalPages;
    _totalResults = totalResults;
    _errorCode = errorCode;
    _errorMessage = errorMessage;
    _result = result;
    _hasError = hasError;
    _customModelState = customModelState;
    _id = id;
    _message = message;
    _registerOrgId = registerOrgId;
    _organizationName = organizationName;
    _academicYearId = academicYearId;
    _academicYearName = academicYearName;
    _dataList = dataList;
    _isEdit = isEdit;
    _localeId = localeId;
    _createdBy = createdBy;
    _createdByName = createdByName;
    _createdDate = createdDate;
    _modifiedBy = modifiedBy;
    _modifiedByName = modifiedByName;
    _modifiedDate = modifiedDate;
    _formatedCreatedDate = formatedCreatedDate;
    _formatedModifiedDate = formatedModifiedDate;
    _statusId = statusId;
    _statusName = statusName;
}

  MenuListResponseModel.fromJson(dynamic json) {
    if (json['websiteMenuList'] != null) {
      _websiteMenuList = [];
      json['websiteMenuList'].forEach((v) {
        _websiteMenuList?.add(WebsiteMenuList.fromJson(v));
      });
    }
    _pageIndex = json['pageIndex'];
    _pageSize = json['pageSize'];
    _totalPages = json['totalPages'];
    _totalResults = json['totalResults'];
    _errorCode = json['errorCode'];
    _errorMessage = json['errorMessage'];
    _result = json['result'];
    _hasError = json['hasError'];
    _customModelState = json['customModelState'];
    _id = json['id'];
    _message = json['message'];
    _registerOrgId = json['registerOrgId'];
    _organizationName = json['organizationName'];
    _academicYearId = json['academicYearId'];
    _academicYearName = json['academicYearName'];
    _dataList = json['dataList'];
    _isEdit = json['isEdit'];
    _localeId = json['localeId'];
    _createdBy = json['createdBy'];
    _createdByName = json['createdByName'];
    _createdDate = json['createdDate'];
    _modifiedBy = json['modifiedBy'];
    _modifiedByName = json['modifiedByName'];
    _modifiedDate = json['modifiedDate'];
    _formatedCreatedDate = json['formatedCreatedDate'];
    _formatedModifiedDate = json['formatedModifiedDate'];
    _statusId = json['statusId'];
    _statusName = json['statusName'];
  }
  List<WebsiteMenuList>? _websiteMenuList;
  dynamic _pageIndex;
  dynamic _pageSize;
  dynamic _totalPages;
  dynamic _totalResults;
  dynamic _errorCode;
  dynamic _errorMessage;
  bool? _result;
  bool? _hasError;
  dynamic _customModelState;
  num? _id;
  dynamic _message;
  num? _registerOrgId;
  dynamic _organizationName;
  num? _academicYearId;
  dynamic _academicYearName;
  dynamic _dataList;
  bool? _isEdit;
  num? _localeId;
  num? _createdBy;
  dynamic _createdByName;
  String? _createdDate;
  num? _modifiedBy;
  dynamic _modifiedByName;
  String? _modifiedDate;
  String? _formatedCreatedDate;
  String? _formatedModifiedDate;
  num? _statusId;
  dynamic _statusName;
MenuListResponseModel copyWith({  List<WebsiteMenuList>? websiteMenuList,
  dynamic pageIndex,
  dynamic pageSize,
  dynamic totalPages,
  dynamic totalResults,
  dynamic errorCode,
  dynamic errorMessage,
  bool? result,
  bool? hasError,
  dynamic customModelState,
  num? id,
  dynamic message,
  num? registerOrgId,
  dynamic organizationName,
  num? academicYearId,
  dynamic academicYearName,
  dynamic dataList,
  bool? isEdit,
  num? localeId,
  num? createdBy,
  dynamic createdByName,
  String? createdDate,
  num? modifiedBy,
  dynamic modifiedByName,
  String? modifiedDate,
  String? formatedCreatedDate,
  String? formatedModifiedDate,
  num? statusId,
  dynamic statusName,
}) => MenuListResponseModel(  websiteMenuList: websiteMenuList ?? _websiteMenuList,
  pageIndex: pageIndex ?? _pageIndex,
  pageSize: pageSize ?? _pageSize,
  totalPages: totalPages ?? _totalPages,
  totalResults: totalResults ?? _totalResults,
  errorCode: errorCode ?? _errorCode,
  errorMessage: errorMessage ?? _errorMessage,
  result: result ?? _result,
  hasError: hasError ?? _hasError,
  customModelState: customModelState ?? _customModelState,
  id: id ?? _id,
  message: message ?? _message,
  registerOrgId: registerOrgId ?? _registerOrgId,
  organizationName: organizationName ?? _organizationName,
  academicYearId: academicYearId ?? _academicYearId,
  academicYearName: academicYearName ?? _academicYearName,
  dataList: dataList ?? _dataList,
  isEdit: isEdit ?? _isEdit,
  localeId: localeId ?? _localeId,
  createdBy: createdBy ?? _createdBy,
  createdByName: createdByName ?? _createdByName,
  createdDate: createdDate ?? _createdDate,
  modifiedBy: modifiedBy ?? _modifiedBy,
  modifiedByName: modifiedByName ?? _modifiedByName,
  modifiedDate: modifiedDate ?? _modifiedDate,
  formatedCreatedDate: formatedCreatedDate ?? _formatedCreatedDate,
  formatedModifiedDate: formatedModifiedDate ?? _formatedModifiedDate,
  statusId: statusId ?? _statusId,
  statusName: statusName ?? _statusName,
);
  List<WebsiteMenuList>? get websiteMenuList => _websiteMenuList;
  dynamic get pageIndex => _pageIndex;
  dynamic get pageSize => _pageSize;
  dynamic get totalPages => _totalPages;
  dynamic get totalResults => _totalResults;
  dynamic get errorCode => _errorCode;
  dynamic get errorMessage => _errorMessage;
  bool? get result => _result;
  bool? get hasError => _hasError;
  dynamic get customModelState => _customModelState;
  num? get id => _id;
  dynamic get message => _message;
  num? get registerOrgId => _registerOrgId;
  dynamic get organizationName => _organizationName;
  num? get academicYearId => _academicYearId;
  dynamic get academicYearName => _academicYearName;
  dynamic get dataList => _dataList;
  bool? get isEdit => _isEdit;
  num? get localeId => _localeId;
  num? get createdBy => _createdBy;
  dynamic get createdByName => _createdByName;
  String? get createdDate => _createdDate;
  num? get modifiedBy => _modifiedBy;
  dynamic get modifiedByName => _modifiedByName;
  String? get modifiedDate => _modifiedDate;
  String? get formatedCreatedDate => _formatedCreatedDate;
  String? get formatedModifiedDate => _formatedModifiedDate;
  num? get statusId => _statusId;
  dynamic get statusName => _statusName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_websiteMenuList != null) {
      map['websiteMenuList'] = _websiteMenuList?.map((v) => v.toJson()).toList();
    }
    map['pageIndex'] = _pageIndex;
    map['pageSize'] = _pageSize;
    map['totalPages'] = _totalPages;
    map['totalResults'] = _totalResults;
    map['errorCode'] = _errorCode;
    map['errorMessage'] = _errorMessage;
    map['result'] = _result;
    map['hasError'] = _hasError;
    map['customModelState'] = _customModelState;
    map['id'] = _id;
    map['message'] = _message;
    map['registerOrgId'] = _registerOrgId;
    map['organizationName'] = _organizationName;
    map['academicYearId'] = _academicYearId;
    map['academicYearName'] = _academicYearName;
    map['dataList'] = _dataList;
    map['isEdit'] = _isEdit;
    map['localeId'] = _localeId;
    map['createdBy'] = _createdBy;
    map['createdByName'] = _createdByName;
    map['createdDate'] = _createdDate;
    map['modifiedBy'] = _modifiedBy;
    map['modifiedByName'] = _modifiedByName;
    map['modifiedDate'] = _modifiedDate;
    map['formatedCreatedDate'] = _formatedCreatedDate;
    map['formatedModifiedDate'] = _formatedModifiedDate;
    map['statusId'] = _statusId;
    map['statusName'] = _statusName;
    return map;
  }

}

MenuListResponseModel menuListResponseModelFromJson(String str) => MenuListResponseModel.fromJson(json.decode(str));
String menuListResponseModelToJson(MenuListResponseModel data) => json.encode(data.toJson());


class WebsiteMenuList {
  WebsiteMenuList({
      num? menuId, 
      num? storeId, 
      String? menuCode, 
      String? menuName, 
      String? menuLink, 
      num? displayNumber, 
      dynamic menuLocaleJson, 
      num? id, 
      dynamic message, 
      num? registerOrgId, 
      dynamic organizationName, 
      num? academicYearId, 
      dynamic academicYearName, 
      dynamic dataList, 
      bool? isEdit, 
      num? localeId, 
      num? createdBy, 
      dynamic createdByName, 
      String? createdDate, 
      num? modifiedBy, 
      dynamic modifiedByName, 
      String? modifiedDate, 
      String? formatedCreatedDate, 
      String? formatedModifiedDate, 
      num? statusId, 
      dynamic statusName,}){
    _menuId = menuId;
    _storeId = storeId;
    _menuCode = menuCode;
    _menuName = menuName;
    _menuLink = menuLink;
    _displayNumber = displayNumber;
    _menuLocaleJson = menuLocaleJson;
    _id = id;
    _message = message;
    _registerOrgId = registerOrgId;
    _organizationName = organizationName;
    _academicYearId = academicYearId;
    _academicYearName = academicYearName;
    _dataList = dataList;
    _isEdit = isEdit;
    _localeId = localeId;
    _createdBy = createdBy;
    _createdByName = createdByName;
    _createdDate = createdDate;
    _modifiedBy = modifiedBy;
    _modifiedByName = modifiedByName;
    _modifiedDate = modifiedDate;
    _formatedCreatedDate = formatedCreatedDate;
    _formatedModifiedDate = formatedModifiedDate;
    _statusId = statusId;
    _statusName = statusName;
}

  WebsiteMenuList.fromJson(dynamic json) {
    _menuId = json['menuId'];
    _storeId = json['storeId'];
    _menuCode = json['menuCode'];
    _menuName = json['menuName'];
    _menuLink = json['menuLink'];
    _displayNumber = json['displayNumber'];
    _menuLocaleJson = json['menuLocaleJson'];
    _id = json['id'];
    _message = json['message'];
    _registerOrgId = json['registerOrgId'];
    _organizationName = json['organizationName'];
    _academicYearId = json['academicYearId'];
    _academicYearName = json['academicYearName'];
    _dataList = json['dataList'];
    _isEdit = json['isEdit'];
    _localeId = json['localeId'];
    _createdBy = json['createdBy'];
    _createdByName = json['createdByName'];
    _createdDate = json['createdDate'];
    _modifiedBy = json['modifiedBy'];
    _modifiedByName = json['modifiedByName'];
    _modifiedDate = json['modifiedDate'];
    _formatedCreatedDate = json['formatedCreatedDate'];
    _formatedModifiedDate = json['formatedModifiedDate'];
    _statusId = json['statusId'];
    _statusName = json['statusName'];
  }
  num? _menuId;
  num? _storeId;
  String? _menuCode;
  String? _menuName;
  String? _menuLink;
  num? _displayNumber;
  dynamic _menuLocaleJson;
  num? _id;
  dynamic _message;
  num? _registerOrgId;
  dynamic _organizationName;
  num? _academicYearId;
  dynamic _academicYearName;
  dynamic _dataList;
  bool? _isEdit;
  num? _localeId;
  num? _createdBy;
  dynamic _createdByName;
  String? _createdDate;
  num? _modifiedBy;
  dynamic _modifiedByName;
  String? _modifiedDate;
  String? _formatedCreatedDate;
  String? _formatedModifiedDate;
  num? _statusId;
  dynamic _statusName;
WebsiteMenuList copyWith({  num? menuId,
  num? storeId,
  String? menuCode,
  String? menuName,
  String? menuLink,
  num? displayNumber,
  dynamic menuLocaleJson,
  num? id,
  dynamic message,
  num? registerOrgId,
  dynamic organizationName,
  num? academicYearId,
  dynamic academicYearName,
  dynamic dataList,
  bool? isEdit,
  num? localeId,
  num? createdBy,
  dynamic createdByName,
  String? createdDate,
  num? modifiedBy,
  dynamic modifiedByName,
  String? modifiedDate,
  String? formatedCreatedDate,
  String? formatedModifiedDate,
  num? statusId,
  dynamic statusName,
}) => WebsiteMenuList(  menuId: menuId ?? _menuId,
  storeId: storeId ?? _storeId,
  menuCode: menuCode ?? _menuCode,
  menuName: menuName ?? _menuName,
  menuLink: menuLink ?? _menuLink,
  displayNumber: displayNumber ?? _displayNumber,
  menuLocaleJson: menuLocaleJson ?? _menuLocaleJson,
  id: id ?? _id,
  message: message ?? _message,
  registerOrgId: registerOrgId ?? _registerOrgId,
  organizationName: organizationName ?? _organizationName,
  academicYearId: academicYearId ?? _academicYearId,
  academicYearName: academicYearName ?? _academicYearName,
  dataList: dataList ?? _dataList,
  isEdit: isEdit ?? _isEdit,
  localeId: localeId ?? _localeId,
  createdBy: createdBy ?? _createdBy,
  createdByName: createdByName ?? _createdByName,
  createdDate: createdDate ?? _createdDate,
  modifiedBy: modifiedBy ?? _modifiedBy,
  modifiedByName: modifiedByName ?? _modifiedByName,
  modifiedDate: modifiedDate ?? _modifiedDate,
  formatedCreatedDate: formatedCreatedDate ?? _formatedCreatedDate,
  formatedModifiedDate: formatedModifiedDate ?? _formatedModifiedDate,
  statusId: statusId ?? _statusId,
  statusName: statusName ?? _statusName,
);
  num? get menuId => _menuId;
  num? get storeId => _storeId;
  String? get menuCode => _menuCode;
  String? get menuName => _menuName;
  String? get menuLink => _menuLink;
  num? get displayNumber => _displayNumber;
  dynamic get menuLocaleJson => _menuLocaleJson;
  num? get id => _id;
  dynamic get message => _message;
  num? get registerOrgId => _registerOrgId;
  dynamic get organizationName => _organizationName;
  num? get academicYearId => _academicYearId;
  dynamic get academicYearName => _academicYearName;
  dynamic get dataList => _dataList;
  bool? get isEdit => _isEdit;
  num? get localeId => _localeId;
  num? get createdBy => _createdBy;
  dynamic get createdByName => _createdByName;
  String? get createdDate => _createdDate;
  num? get modifiedBy => _modifiedBy;
  dynamic get modifiedByName => _modifiedByName;
  String? get modifiedDate => _modifiedDate;
  String? get formatedCreatedDate => _formatedCreatedDate;
  String? get formatedModifiedDate => _formatedModifiedDate;
  num? get statusId => _statusId;
  dynamic get statusName => _statusName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['menuId'] = _menuId;
    map['storeId'] = _storeId;
    map['menuCode'] = _menuCode;
    map['menuName'] = _menuName;
    map['menuLink'] = _menuLink;
    map['displayNumber'] = _displayNumber;
    map['menuLocaleJson'] = _menuLocaleJson;
    map['id'] = _id;
    map['message'] = _message;
    map['registerOrgId'] = _registerOrgId;
    map['organizationName'] = _organizationName;
    map['academicYearId'] = _academicYearId;
    map['academicYearName'] = _academicYearName;
    map['dataList'] = _dataList;
    map['isEdit'] = _isEdit;
    map['localeId'] = _localeId;
    map['createdBy'] = _createdBy;
    map['createdByName'] = _createdByName;
    map['createdDate'] = _createdDate;
    map['modifiedBy'] = _modifiedBy;
    map['modifiedByName'] = _modifiedByName;
    map['modifiedDate'] = _modifiedDate;
    map['formatedCreatedDate'] = _formatedCreatedDate;
    map['formatedModifiedDate'] = _formatedModifiedDate;
    map['statusId'] = _statusId;
    map['statusName'] = _statusName;
    return map;
  }

}

WebsiteMenuList websiteMenuListFromJson(String str) => WebsiteMenuList.fromJson(json.decode(str));

String websiteMenuListToJson(WebsiteMenuList data) => json.encode(data.toJson());