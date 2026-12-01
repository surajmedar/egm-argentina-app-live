class DigitalCourseRequestModel {
  List<DigitalCourseList> digitalCourseList;
  int? portalId;
  int? userId;
  String? orderNumber;
  double? totalMrpProductPrice;
  double? totalSalesProductPrice;
  double? totalTaxPrice;
  double? totalDiscountPrice;
  double? totalProductPrice;
  double? totalShippingPrice;
  double? totalOrderPrice;
  int? currencyId;
  int? paymentId;
  int? paymentStatusId;

  DigitalCourseRequestModel(
      {required this.digitalCourseList,
        this.portalId,
        this.userId,
        this.orderNumber,
        this.totalMrpProductPrice,
        this.totalSalesProductPrice,
        this.totalTaxPrice,
        this.totalDiscountPrice,
        this.totalProductPrice,
        this.totalShippingPrice,
        this.totalOrderPrice,
        this.currencyId,
        this.paymentId,
        this.paymentStatusId,
      });

  factory DigitalCourseRequestModel.fromJson(Map<String, dynamic> json) {
    return DigitalCourseRequestModel(
        digitalCourseList: (json['CourseListJson'] as List<dynamic>)
          .map((e) => DigitalCourseList.fromJson(e))
          .toList(),
        portalId: json['PortalId'],
        userId: json['UserId'],
        orderNumber: json['OrderNumber'],
        totalMrpProductPrice: json['TotalMrpProductPrice'],
        totalSalesProductPrice: json['TotalSalesProductPrice'],
        totalTaxPrice: json['TotalTaxPrice'],
        totalDiscountPrice: json['TotalDiscountPrice'],
        totalProductPrice: json['TotalProductPrice'],
        totalShippingPrice: json['TotalShippingPrice'],
        totalOrderPrice: json['TotalOrderPrice'],
        currencyId: json['CurrencyId'],
        paymentId: json['PaymentId'],
        paymentStatusId: json['PaymentStatusId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'CourseListJson': digitalCourseList.map((e) => e.toJson()).toList(),
      'PortalId': portalId,
      'UserId': userId,
      'OrderNumber': orderNumber,
      'TotalMrpProductPrice': totalMrpProductPrice,
      'TotalSalesProductPrice': totalSalesProductPrice,
      'TotalTaxPrice': totalTaxPrice,
      'TotalDiscountPrice': totalDiscountPrice,
      'TotalProductPrice': totalProductPrice,
      'TotalShippingPrice': totalShippingPrice,
      'TotalOrderPrice': totalOrderPrice,
      'CurrencyId': currencyId,
      'PaymentId': paymentId,
      'PaymentStatusId': paymentStatusId
    };
  }
}

class DigitalCourseList {
  int? courseId;
  int? quantity;
  int? mrpPrice;
  int? salePrice;
  String? courseName;
  int? discountPrice;
  int? taxPrice;
  int? shippingPrice;
  int? totalPrice;
  int? dataProcess;

  DigitalCourseList({
    this.courseId,
    this.courseName,
    this.quantity,
    this.mrpPrice,
    this.salePrice,
    this.discountPrice,
    this.taxPrice,
    this.shippingPrice,
    this.totalPrice,
    this.dataProcess,
  });

  factory DigitalCourseList.fromJson(Map<String, dynamic> json) {
    return DigitalCourseList(
      courseId: json['courseId'],
      courseName: json['courseName'],
      quantity: json['Quantity'],
      mrpPrice: json['MrpPrice'],
      salePrice: json['SalePrice'],
      discountPrice: json['discountPrice'],
      taxPrice: json['TaxPrice'],
      shippingPrice: json['ShippingPrice'],
      totalPrice: json['TotalPrice'],
      dataProcess: json['DataProcess'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'courseId': courseId,
      'courseName': courseName,
      'Quantity': quantity,
      'MrpPrice': mrpPrice,
      'SalePrice': salePrice,
      'discountPrice': discountPrice,
      'TaxPrice': taxPrice,
      'ShippingPrice': shippingPrice,
      'TotalPrice': totalPrice,
      'DataProcess': dataProcess,
    };
  }
}
