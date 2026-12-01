class SaveProductOrderRequestModel {
  List<ProductListJson>? productListJson;
  int? portalId;
  int? cartId;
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

  SaveProductOrderRequestModel({
    this.productListJson,
    this.portalId,
    this.cartId,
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

  factory SaveProductOrderRequestModel.fromJson(Map<String, dynamic> json) {
    return SaveProductOrderRequestModel(
      productListJson: json['ProductListJson'] != null
          ? List<ProductListJson>.from(
          json['ProductListJson'].map((i) => ProductListJson.fromJson(i)))
          : null,
      portalId: json['PortalId'],
      cartId: json['CartId'],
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
      'ProductListJson': productListJson?.map((i) => i.toJson()).toList(),
      'PortalId': portalId,
      'CartId': cartId,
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

class ProductListJson {
  int? productId;
  int? unitId;
  int? quantity;
  int? mrpPrice;
  String? salePrice;
  int? discountPrice;
  int? taxPrice;
  int? productPrice;
  int? shippingPrice;
  int? totalPrice;
  int? dataProcess;

  ProductListJson({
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

  factory ProductListJson.fromJson(Map<String, dynamic> json) {
    return ProductListJson(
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

