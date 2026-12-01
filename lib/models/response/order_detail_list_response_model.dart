class OrderDetailListResponseModel {
  final OrderModel? orderModel;
  final String? errorMessage;
  final String? message;
  final bool? result;

  OrderDetailListResponseModel(
      {
        this.orderModel,
        this.errorMessage,
        this.message,
        this.result
      });

  factory OrderDetailListResponseModel.fromJson(Map<String, dynamic> data) =>
      _$OrderDetailListResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$OrderDetailListResponseModelToJson(this);
}

OrderDetailListResponseModel _$OrderDetailListResponseModelFromJson(Map<String, dynamic> json) =>
    OrderDetailListResponseModel(
      orderModel: json['orderModel'] == null
          ? null
          : OrderModel.fromJson(json['orderModel'] as Map<String, dynamic>),
      errorMessage: json['errorMessage'] as String?,
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$OrderDetailListResponseModelToJson(OrderDetailListResponseModel instance) =>
    <String, dynamic>{
      'orderModel': instance.orderModel,
      'errorMessage': instance.errorMessage,
      'message': instance.message,
      'result': instance.result,
    };

class OrderModel {
  final int? orderId;
  final String? orderNumber;
  final int? customerId;
  final String? customerName;
  final int? shippingId;
  final int? orderStatusId;
  final double? totalMrpPrice;
  final double? totalSalesPrice;
  final double? totalOrderPrice;
  final double? totalDiscountPrice;
  final int? shippingAddressId;
  final int? billingAddressId;
  final List<ProductMappingList>? productMappingList;

  OrderModel({
    this.orderId,
    this.orderNumber,
    this.customerId,
    this.customerName,
    this.shippingId,
    this.orderStatusId,
    this.totalMrpPrice,
    this.totalSalesPrice,
    this.totalOrderPrice,
    this.totalDiscountPrice,
    this.productMappingList,
    this.shippingAddressId,
    this.billingAddressId,
  });

  factory OrderModel.fromJson(Map<String, dynamic> data) =>
      _$OrderModelFromJson(data);

  Map<String, dynamic> toJson() => _$OrderModelToJson(this);
}

OrderModel _$OrderModelFromJson(Map<String, dynamic> json) =>
    OrderModel(
      productMappingList: (json['productMappingList'] as List<dynamic>?)
          ?.map((e) => ProductMappingList.fromJson(e as Map<String, dynamic>))
          .toList(),
      orderId: json['orderId'] as int?,
      orderNumber: json['orderNumber'] as String?,
      customerId: json['customerId'] as int?,
      customerName: json['customerName'] as String?,
      shippingId: json['shippingId'] as int?,
      orderStatusId: json['orderStatusId'] as int?,
      totalMrpPrice: json['totalMrpPrice'] as double?,
      totalSalesPrice: json['totalSalesPrice'] as double?,
      totalOrderPrice: json['totalOrderPrice'] as double?,
      totalDiscountPrice: json['totalDiscountPrice'] as double?,
      shippingAddressId: json['shippingAddressId'] as int?,
      billingAddressId: json['billingAddressId'] as int?,
    );

Map<String, dynamic> _$OrderModelToJson(OrderModel instance) =>
    <String, dynamic>{
      'productMappingList': instance.productMappingList?.map((e) => e.toJson()).toList(),
      'orderId': instance.orderId,
      'orderNumber': instance.orderNumber,
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'shippingId': instance.shippingId,
      'orderStatusId': instance.orderStatusId,
      'totalMrpPrice': instance.totalMrpPrice,
      'totalSalesPrice': instance.totalSalesPrice,
      'totalOrderPrice': instance.totalOrderPrice,
      'totalDiscountPrice': instance.totalDiscountPrice,
      'shippingAddressId': instance.shippingAddressId,
      'billingAddressId': instance.billingAddressId,
    };

class ProductMappingList {
  final int? orderProductMappingId;
  final int? userId;
  final int? referenceId;
  final String? categoryName;
  final int? productId;
  final String? productName;
  final String? productImage;
  final int? quantity;
  final String? unitName;
  final double? mrpPrice;
  final double? salePrice;
  final double? taxPrice;
  final double? shippingPrice;
  final double? discountPrice;
  final double? productPrice;
  final double? totalPrice;

  ProductMappingList(
      {
        this.orderProductMappingId, this.userId, this.referenceId,
        this.categoryName, this.productId, this.productName,this.productImage,
        this.quantity, this.unitName, this.mrpPrice, this.salePrice, this.taxPrice,
        this.shippingPrice,
        this.discountPrice,
        this.productPrice,
        this.totalPrice,
      });

  factory ProductMappingList.fromJson(Map<String, dynamic> data) =>
      _$ProductMappingListFromJson(data);

  Map<String, dynamic> toJson() => _$ProductMappingListToJson(this);
}

ProductMappingList _$ProductMappingListFromJson(Map<String, dynamic> json) =>
    ProductMappingList(
      orderProductMappingId: json['orderProductMappingId'] as int?,
      userId: json['userId'] as int?,
      referenceId: json['referenceId'] as int?,
      categoryName: json['categoryName'] as String?,
      productId: json['productId'] as int?,
      productName: json['productName'] as String?,
      productImage: json['productImage'] as String?,
      quantity: json['quantity'] as int?,
      unitName: json['unitName'] as String?,
      mrpPrice: json['mrpPrice'] as double?,
      salePrice: json['salePrice'] as double?,
      taxPrice: json['taxPrice'] as double?,
      shippingPrice: json['shippingPrice'] as double?,
      discountPrice: json['discountPrice'] as double?,
      productPrice: json['productPrice'] as double?,
      totalPrice: json['totalPrice'] as double?,
    );

Map<String, dynamic> _$ProductMappingListToJson(ProductMappingList instance) =>
    <String, dynamic>{
      'orderProductMappingId': instance.orderProductMappingId,
      'userId': instance.userId,
      'referenceId': instance.referenceId,
      'categoryName': instance.categoryName,
      'productId': instance.productId,
      'productName': instance.productName,
      'productImage': instance.productImage,
      'quantity': instance.quantity,
      'unitName': instance.unitName,
      'mrpPrice': instance.mrpPrice,
      'salePrice': instance.salePrice,
      'taxPrice': instance.taxPrice,
      'shippingPrice': instance.shippingPrice,
      'discountPrice': instance.discountPrice,
      'productPrice': instance.productPrice,
      'totalPrice': instance.totalPrice,
    };