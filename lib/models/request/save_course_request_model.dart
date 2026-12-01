class SaveCourseRequestModel {
  CourseListJson courseListJson;
  int? portalId;
  int? userId;
  String? orderNumber;
  int? shippingAddressId;
  int? billingAddressId;
  double? totalMrpProductPrice;
  double? totalSalesProductPrice;
  double? totalTaxPrice;
  double? totalDiscountPrice;
  double? totalProductPrice;
  double? totalShippingPrice;
  double? totalOrderPrice;
  int? shippingId;
  int? paymentId;

  SaveCourseRequestModel(
      {required this.courseListJson,
      this.portalId,
      this.userId,
      this.orderNumber,
      this.shippingAddressId,
      this.billingAddressId,
      this.totalMrpProductPrice,
      this.totalSalesProductPrice,
      this.totalTaxPrice,
      this.totalDiscountPrice,
      this.totalProductPrice,
      this.totalShippingPrice,
      this.totalOrderPrice,
      this.shippingId,
      this.paymentId});

  factory SaveCourseRequestModel.fromJson(Map<String, dynamic> json) {
    return SaveCourseRequestModel(
        courseListJson: json['CourseListJson'],
        portalId: json['PortalId'],
        userId: json['UserId'],
        orderNumber: json['OrderNumber'],
        shippingAddressId: json['ShippingAddressId'],
        billingAddressId: json['BillingAddressId'],
        totalMrpProductPrice: json['TotalMrpProductPrice'],
        totalSalesProductPrice: json['TotalSalesProductPrice'],
        totalTaxPrice: json['TotalTaxPrice'],
        totalDiscountPrice: json['TotalDiscountPrice'],
        totalProductPrice: json['TotalProductPrice'],
        totalShippingPrice: json['TotalShippingPrice'],
        totalOrderPrice: json['TotalOrderPrice'],
        shippingId: json['ShippingId'],
        paymentId: json['PaymentId']);
  }

  Map<String, dynamic> toJson() {
    return {
      'CourseListJson': courseListJson,
      'PortalId': portalId,
      'UserId': userId,
      'OrderNumber': orderNumber,
      'ShippingAddressId': shippingAddressId,
      'BillingAddressId': billingAddressId,
      'TotalMrpProductPrice': totalMrpProductPrice,
      'TotalSalesProductPrice': totalSalesProductPrice,
      'TotalTaxPrice': totalTaxPrice,
      'TotalDiscountPrice': totalDiscountPrice,
      'TotalProductPrice': totalProductPrice,
      'TotalShippingPrice': totalShippingPrice,
      'TotalOrderPrice': totalOrderPrice,
      'ShippingId': shippingId,
      'PaymentId': paymentId
    };
  }
}

class CourseListJson {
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

  CourseListJson({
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

  factory CourseListJson.fromJson(Map<String, dynamic> json) {
    return CourseListJson(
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
