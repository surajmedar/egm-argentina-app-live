class OrdersResponseModel {
  final CheckoutReceiptListModel? checkoutReceiptListModel;
  final String? errorMessage;
  final String? message;
  final bool? result;

  OrdersResponseModel(
      {this.checkoutReceiptListModel,
      this.errorMessage,
      this.message,
      this.result});

  factory OrdersResponseModel.fromJson(Map<String, dynamic> data) =>
      _$OrdersResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$OrdersResponseModelToJson(this);
}

OrdersResponseModel _$OrdersResponseModelFromJson(Map<String, dynamic> json) =>
    OrdersResponseModel(
      checkoutReceiptListModel: json['checkoutReceiptListModel'] == null
          ? null
          : CheckoutReceiptListModel.fromJson(
              json['checkoutReceiptListModel'] as Map<String, dynamic>),
      errorMessage: json['errorMessage'] as String?,
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$OrdersResponseModelToJson(
        OrdersResponseModel instance) =>
    <String, dynamic>{
      'checkoutReceiptListModel': instance.checkoutReceiptListModel,
      'errorMessage': instance.errorMessage,
      'message': instance.message,
      'result': instance.result,
    };

class CheckoutReceiptListModel {
  final List<OrderList>? orderList;

  CheckoutReceiptListModel({
    this.orderList,
  });

  factory CheckoutReceiptListModel.fromJson(Map<String, dynamic> data) =>
      _$CheckoutReceiptListModelFromJson(data);

  Map<String, dynamic> toJson() => _$CheckoutReceiptListModelToJson(this);
}

CheckoutReceiptListModel _$CheckoutReceiptListModelFromJson(
        Map<String, dynamic> json) =>
    CheckoutReceiptListModel(
      orderList: (json['orderList'] as List<dynamic>?)
          ?.map((e) => OrderList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CheckoutReceiptListModelToJson(
        CheckoutReceiptListModel instance) =>
    <String, dynamic>{
      'orderList': instance.orderList?.map((e) => e.toJson()).toList(),
    };

class OrderList {
  final int? orderId;
  final int? orderStatusId;
  final String? orderStatusName;
  final int? orderTypeId;
  final String? orderTypeName;
  final String? orderNumber;
  final String? customerName;
  final String? orderDate;
  final double? totalProductMrpPrice;
  final double? totalProductPrice;
  final double? totalTaxPrice;
  final double? totalShippingPrice;
  final double? totalDiscountPrice;
  final double? totalOrderPrice;
  final int? shippingId;
  final String? shippingName;
  final int? paymentId;
  final String? paymentName;

  OrderList(
      {
        this.orderId, this.orderStatusId, this.orderStatusName,
        this.orderTypeId, this.orderTypeName, this.orderNumber,
        this.customerName, this.orderDate, this.totalProductMrpPrice,
        this.totalProductPrice, this.totalTaxPrice, this.totalShippingPrice,
        this.totalDiscountPrice, this.totalOrderPrice, this.shippingId,
        this.shippingName, this.paymentId, this.paymentName,
      });

  factory OrderList.fromJson(Map<String, dynamic> data) =>
      _$OrderListFromJson(data);

  Map<String, dynamic> toJson() => _$OrderListToJson(this);
}

OrderList _$OrderListFromJson(Map<String, dynamic> json) =>
    OrderList(
      orderId: json['orderId'] as int?,
      orderStatusId: json['orderStatusId'] as int?,
      orderStatusName: json['orderStatusName'] as String?,
      orderTypeId: json['orderTypeId'] as int?,
      orderTypeName: json['orderTypeName'] as String?,
      orderNumber: json['orderNumber'] as String?,
      customerName: json['customerName'] as String?,
      orderDate: json['orderDate'] as String?,
      totalProductMrpPrice: json['totalProductMrpPrice'] as double?,
      totalProductPrice: json['totalProductPrice'] as double?,
      totalTaxPrice: json['totalTaxPrice'] as double?,
      totalShippingPrice: json['totalShippingPrice'] as double?,
      totalDiscountPrice: json['totalDiscountPrice'] as double?,
      totalOrderPrice: json['totalOrderPrice'] as double?,
      shippingId: json['shippingId'] as int?,
      shippingName: json['shippingName'] as String?,
      paymentId: json['paymentId'] as int?,
      paymentName: json['paymentname'] as String?,
    );

Map<String, dynamic> _$OrderListToJson(OrderList instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'orderStatusId': instance.orderStatusId,
      'orderStatusName': instance.orderStatusName,
      'orderTypeId': instance.orderTypeId,
      'orderTypeName': instance.orderTypeName,
      'orderNumber': instance.orderNumber,
      'customerName': instance.customerName,
      'orderDate': instance.orderDate,
      'totalProductMrpPrice': instance.totalProductMrpPrice,
      'totalProductPrice': instance.totalProductPrice,
      'totalTaxPrice': instance.totalTaxPrice,
      'totalShippingPrice': instance.totalShippingPrice,
      'totalDiscountPrice': instance.totalDiscountPrice,
      'totalOrderPrice': instance.totalOrderPrice,
      'shippingId': instance.shippingId,
      'shippingName': instance.shippingName,
      'paymentId': instance.paymentId,
      'paymentname': instance.paymentName,
    };