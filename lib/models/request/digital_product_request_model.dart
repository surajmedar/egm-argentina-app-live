// class OrderRequest {
//   final String productListJson;
//   final int portalId;
//   final int userId;
//   final String orderNumber;
//   final double totalMrpProductPrice;
//   final double totalSalesProductPrice;
//   final double totalTaxPrice;
//   final double totalDiscountPrice;
//   final double totalProductPrice;
//   final double totalShippingPrice;
//   final double totalOrderPrice;
//   final int currencyId;
//   final int paymentId;
//   final int paymentStatusId;
//
//   OrderRequest({
//     required this.productListJson,
//     required this.portalId,
//     required this.userId,
//     required this.orderNumber,
//     required this.totalMrpProductPrice,
//     required this.totalSalesProductPrice,
//     required this.totalTaxPrice,
//     required this.totalDiscountPrice,
//     required this.totalProductPrice,
//     required this.totalShippingPrice,
//     required this.totalOrderPrice,
//     required this.currencyId,
//     required this.paymentId,
//     required this.paymentStatusId,
//   });
//
//   Map<String, dynamic> toJson() {
//     return {
//       "ProductListJson": productListJson,
//       "PortalId": portalId,
//       "UserId": userId,
//       "OrderNumber": orderNumber,
//       "TotalMrpProductPrice": totalMrpProductPrice,
//       "TotalSalesProductPrice": totalSalesProductPrice,
//       "TotalTaxPrice": totalTaxPrice,
//       "TotalDiscountPrice": totalDiscountPrice,
//       "TotalProductPrice": totalProductPrice,
//       "TotalShippingPrice": totalShippingPrice,
//       "TotalOrderPrice": totalOrderPrice,
//       "CurrencyId": currencyId,
//       "PaymentId": paymentId,
//       "PaymentStatusId": paymentStatusId,
//     };
//   }
// }


// class SaveDigitalProductRequestModel {
//   DigitalProductListJson digitalProductListJson;
//   int? portalId;
//   int? userId;
//   String? orderNumber;
//   double? totalMrpProductPrice;
//   double? totalSalesProductPrice;
//   double? totalTaxPrice;
//   double? totalDiscountPrice;
//   double? totalProductPrice;
//   double? totalShippingPrice;
//   double? totalOrderPrice;
//   int? currencyId;
//   int? paymentId;
//   int? paymentStatusId;
//
//   SaveDigitalProductRequestModel(
//       {required this.digitalProductListJson,
//         this.portalId,
//         this.userId,
//         this.orderNumber,
//         this.totalMrpProductPrice,
//         this.totalSalesProductPrice,
//         this.totalTaxPrice,
//         this.totalDiscountPrice,
//         this.totalProductPrice,
//         this.totalShippingPrice,
//         this.totalOrderPrice,
//         this.currencyId,
//         this.paymentId,
//         this.paymentStatusId});
//
//   factory SaveDigitalProductRequestModel.fromJson(Map<String, dynamic> json) {
//     return SaveDigitalProductRequestModel(
//         digitalProductListJson: json['ProductListJson'],
//         portalId: json['PortalId'],
//         userId: json['UserId'],
//         orderNumber: json['OrderNumber'],
//         totalMrpProductPrice: json['TotalMrpProductPrice'],
//         totalSalesProductPrice: json['TotalSalesProductPrice'],
//         totalTaxPrice: json['TotalTaxPrice'],
//         totalDiscountPrice: json['TotalDiscountPrice'],
//         totalProductPrice: json['TotalProductPrice'],
//         totalShippingPrice: json['TotalShippingPrice'],
//         totalOrderPrice: json['TotalOrderPrice'],
//         currencyId: json['CurrencyId'],
//         paymentId: json['PaymentId'],
//         paymentStatusId: json['PaymentStatusId']);
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'ProductListJson': digitalProductListJson,
//       'PortalId': portalId,
//       'UserId': userId,
//       'OrderNumber': orderNumber,
//       'TotalMrpProductPrice': totalMrpProductPrice,
//       'TotalSalesProductPrice': totalSalesProductPrice,
//       'TotalTaxPrice': totalTaxPrice,
//       'TotalDiscountPrice': totalDiscountPrice,
//       'TotalProductPrice': totalProductPrice,
//       'TotalShippingPrice': totalShippingPrice,
//       'TotalOrderPrice': totalOrderPrice,
//       'CurrencyId': currencyId,
//       'PaymentId': paymentId,
//       'PaymentStatusId': paymentStatusId
//     };
//   }
// }
//
// class DigitalProductListJson {
//   int? unitId;
//   int? quantity;
//   double? mrpPrice;
//   double? salePrice;
//   int? discountPrice;
//   int? taxPrice;
//   int? productPrice;
//   int? shippingPrice;
//   int? totalPrice;
//   int? dataProcess;
//
//   DigitalProductListJson({
//     this.unitId,
//     this.quantity,
//     this.mrpPrice,
//     this.salePrice,
//     this.discountPrice,
//     this.taxPrice,
//     this.productPrice,
//     this.shippingPrice,
//     this.totalPrice,
//     this.dataProcess,
//   });
//
//   factory DigitalProductListJson.fromJson(Map<String, dynamic> json) {
//     return DigitalProductListJson(
//       unitId: json['UnitId'],
//       quantity: json['Quantity'],
//       mrpPrice: json['MrpPrice'],
//       salePrice: json['SalePrice'],
//       discountPrice: json['discountPrice'],
//       taxPrice: json['TaxPrice'],
//       productPrice: json['ProductPrice'],
//       shippingPrice: json['ShippingPrice'],
//       totalPrice: json['TotalPrice'],
//       dataProcess: json['DataProcess'],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'UnitId': unitId,
//       'Quantity': quantity,
//       'MrpPrice': mrpPrice,
//       'SalePrice': salePrice,
//       'discountPrice': discountPrice,
//       'TaxPrice': taxPrice,
//       'ProductPrice': productPrice,
//       'ShippingPrice': shippingPrice,
//       'TotalPrice': totalPrice,
//       'DataProcess': dataProcess,
//     };
//   }
// }

class SaveDigitalProductRequestModel {
  List<DigitalProductListJson> digitalProductListJson; // List of products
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

  SaveDigitalProductRequestModel({
    required this.digitalProductListJson,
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

  factory SaveDigitalProductRequestModel.fromJson(Map<String, dynamic> json) {
    return SaveDigitalProductRequestModel(
      digitalProductListJson: (json['ProductListJson'] as List<dynamic>)
          .map((e) => DigitalProductListJson.fromJson(e))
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
      'ProductListJson': digitalProductListJson.map((e) => e.toJson()).toList(),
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
      'PaymentStatusId': paymentStatusId,
    };
  }
}

class DigitalProductListJson {
  int? productId;
  int? unitId;
  int? quantity;
  double? mrpPrice;
  double? salePrice;
  int? discountPrice;
  int? taxPrice;
  int? productPrice;
  int? shippingPrice;
  int? totalPrice;
  int? dataProcess;

  DigitalProductListJson({
    this.productId,
    this.unitId,
    this.quantity,
    this.mrpPrice,
    this.salePrice,
    this.discountPrice,
    this.taxPrice,
    this.productPrice,
    this.shippingPrice,
    this.totalPrice,
    this.dataProcess,
  });

  factory DigitalProductListJson.fromJson(Map<String, dynamic> json) {
    return DigitalProductListJson(
      productId: json['ProductId'],
      unitId: json['UnitId'],
      quantity: json['Quantity'],
      mrpPrice: json['MrpPrice'],
      salePrice: json['SalePrice'],
      discountPrice: json['discountPrice'],
      taxPrice: json['TaxPrice'],
      productPrice: json['ProductPrice'],
      shippingPrice: json['ShippingPrice'],
      totalPrice: json['TotalPrice'],
      dataProcess: json['DataProcess'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ProductId': productId,
      'UnitId': unitId,
      'Quantity': quantity,
      'MrpPrice': mrpPrice,
      'SalePrice': salePrice,
      'discountPrice': discountPrice,
      'TaxPrice': taxPrice,
      'ProductPrice': productPrice,
      'ShippingPrice': shippingPrice,
      'TotalPrice': totalPrice,
      'DataProcess': dataProcess,
    };
  }
}

