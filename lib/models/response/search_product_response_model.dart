import 'package:egmfoundation/models/response/product_response_model.dart';

class SearchProductResponseModel {
  final ProductListModel? productListModel;
  final String? errorMessage;
  final String? message;
  final bool? result;

  SearchProductResponseModel(
      {
        this.productListModel,
        this.errorMessage,
        this.message,
        this.result
      });

  factory SearchProductResponseModel.fromJson(Map<String, dynamic> data) =>
      _$SearchProductResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$SearchProductResponseModelToJson(this);
}

SearchProductResponseModel _$SearchProductResponseModelFromJson(Map<String, dynamic> json) =>
    SearchProductResponseModel(
      productListModel: json['productListModel'] == null
          ? null
          : ProductListModel.fromJson(json['productListModel'] as Map<String, dynamic>),
      errorMessage: json['errorMessage'] as String?,
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$SearchProductResponseModelToJson(SearchProductResponseModel instance) =>
    <String, dynamic>{
      'productListModel': instance.productListModel,
      'errorMessage': instance.errorMessage,
      'message': instance.message,
      'result': instance.result,
    };

class ProductListModel {
  final int? id;
  final String? message;
  final List<ProductList>? productList;

  ProductListModel({
    this.id,
    this.message,
    this.productList,
  });

  factory ProductListModel.fromJson(Map<String, dynamic> data) =>
      _$ProductListModelFromJson(data);

  Map<String, dynamic> toJson() => _$ProductListModelToJson(this);
}

ProductListModel _$ProductListModelFromJson(Map<String, dynamic> json) =>
    ProductListModel(
      productList: (json['productList'] as List<dynamic>?)
          ?.map((e) => ProductList.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: json['id'] as int?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ProductListModelToJson(ProductListModel instance) =>
    <String, dynamic>{
      'productList': instance.productList?.map((e) => e.toJson()).toList(),
      'id': instance.id,
      'message': instance.message,
    };
