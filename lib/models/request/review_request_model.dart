class ReviewRequestModel {
  final int? reviewId;
  final int? productId;
  final int? customerId;
  final double? customerRating;
  final String? comments;
  final bool? isApproved;

  ReviewRequestModel({
    this.reviewId,
    this.productId,
    this.customerId,
    this.customerRating,
    this.comments,
    this.isApproved,
  });

  factory ReviewRequestModel.fromJson(Map<String, dynamic> data) => _$ReviewRequestModelFromJson(data);

  Map<String, dynamic> toJson() => _$ReviewRequestModelToJson(this);
}

ReviewRequestModel _$ReviewRequestModelFromJson(
    Map<String, dynamic> json) =>
    ReviewRequestModel(
      reviewId: json['ReviewId'] as int?,
      productId: json['ProductId'] as int?,
      customerId: json['CustomerId'] as int?,
      customerRating: json['CustomerRating'] as double?,
      comments: json['Comments'] as String?,
      isApproved: json['IsApproved'] as bool?,
    );

Map<String, dynamic> _$ReviewRequestModelToJson(
    ReviewRequestModel instance) =>
    <String, dynamic>{
      'ReviewId': instance.reviewId,
      'ProductId': instance.productId,
      'CustomerId': instance.customerId,
      'CustomerRating': instance.customerRating,
      'Comments': instance.comments,
      'IsApproved': instance.isApproved,
    };