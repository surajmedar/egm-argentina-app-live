class ProductReviewResponseModel {
  final CustomerReviewList? customerReviewList;
  final String? errorMessage;
  final String? message;
  final bool? result;

  ProductReviewResponseModel(
      {this.customerReviewList, this.errorMessage, this.message, this.result});

  factory ProductReviewResponseModel.fromJson(Map<String, dynamic> data) =>
      _$ProductReviewResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$ProductReviewResponseModelToJson(this);
}

ProductReviewResponseModel _$ProductReviewResponseModelFromJson(
    Map<String, dynamic> json) =>
    ProductReviewResponseModel(
      customerReviewList: json['customerReviewList'] == null
          ? null
          : CustomerReviewList.fromJson(
          json['customerReviewList'] as Map<String, dynamic>),
      errorMessage: json['errorMessage'] as String?,
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$ProductReviewResponseModelToJson(
    ProductReviewResponseModel instance) =>
    <String, dynamic>{
      'customerReviewList': instance.customerReviewList,
      'errorMessage': instance.errorMessage,
      'message': instance.message,
      'result': instance.result,
    };

class CustomerReviewList {
  final List<ReviewList>? reviewList;

  CustomerReviewList({
    this.reviewList,
  });

  factory CustomerReviewList.fromJson(Map<String, dynamic> data) =>
      _$CustomerReviewListFromJson(data);

  Map<String, dynamic> toJson() => _$CustomerReviewListToJson(this);
}

CustomerReviewList _$CustomerReviewListFromJson(Map<String, dynamic> json) =>
    CustomerReviewList(
      reviewList: (json['customerReviewList'] as List<dynamic>?)
          ?.map((e) => ReviewList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CustomerReviewListToJson(CustomerReviewList instance) =>
    <String, dynamic>{
      'customerReviewList': instance.reviewList?.map((e) => e.toJson()).toList(),
    };

class ReviewList {
  final int? reviewId;
  final String? customerName;
  final int? customerId;
  final double? customerRating;
  final String? comments;

  ReviewList({
    this.reviewId,
    this.customerName,
    this.customerId,
    this.customerRating,
    this.comments,
  });

  factory ReviewList.fromJson(Map<String, dynamic> data) =>
      _$ReviewListFromJson(data);

  Map<String, dynamic> toJson() => _$ReviewListToJson(this);
}

ReviewList _$ReviewListFromJson(Map<String, dynamic> json) => ReviewList(
  reviewId: json['reviewId'] as int?,
  customerName: json['customerName'] as String?,
  customerId: json['customerId'] as int?,
  customerRating: json['customerRating'] as double?,
  comments: json['comments'] as String?,
);

Map<String, dynamic> _$ReviewListToJson(ReviewList instance) => <String, dynamic>{
  'reviewId': instance.reviewId,
  'customerName': instance.customerName,
  'customerId': instance.customerId,
  'customerRating': instance.customerRating,
  'comments': instance.comments,
};
