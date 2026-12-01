class CourseDetailResponseModel {
  final CourseModel? courseModel;
  final bool? result;
  final String? message;

  CourseDetailResponseModel({this.courseModel, this.result, this.message});

  factory CourseDetailResponseModel.fromJson(Map<String, dynamic> data) =>
      _$CourseDetailResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$CourseDetailResponseModelToJson(this);
}

CourseDetailResponseModel _$CourseDetailResponseModelFromJson(
        Map<String, dynamic> json) =>
    CourseDetailResponseModel(
      courseModel: json['courseModel'] == null
          ? null
          : CourseModel.fromJson(json['courseModel'] as Map<String, dynamic>),
      result: json['result'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$CourseDetailResponseModelToJson(
        CourseDetailResponseModel instance) =>
    <String, dynamic>{
      'courseModel': instance.courseModel,
      'result': instance.result,
      'message': instance.message,
    };

class CourseModel {
  final int? courseId;
  final int? courseTypeId;
  final String? courseName;
  final String? instructorName;
  final int? mediaId;
  final int? moduleCount;
  final int? sessionCount;
  final double? mrpPrice;
  final double? salePrice;
  final double? discountPrice;
  final double? shippingPrice;
  final String? courseDescription;
  final String? mediaUniqueName;
  final String? mediaPath;
  final int? quantity;
  final String? courseCode;

  CourseModel(
      {this.courseId,
      this.courseTypeId,
      this.courseName,
      this.instructorName,
      this.mediaId,
      this.moduleCount,
      this.sessionCount,
      this.mrpPrice,
      this.salePrice,
      this.discountPrice,
      this.shippingPrice,
      this.courseDescription,
      this.mediaUniqueName,
      this.mediaPath,
      this.quantity,
      this.courseCode});

  factory CourseModel.fromJson(Map<String, dynamic> data) =>
      _$CourseModelFromJson(data);

  Map<String, dynamic> toJson() => _$CourseModelToJson(this);
}

CourseModel _$CourseModelFromJson(Map<String, dynamic> json) => CourseModel(
      courseId: json['courseId'] as int?,
      courseTypeId: json['courseTypeId'] as int?,
      courseName: json['courseName'] as String?,
      instructorName: json['instructorName'] as String?,
      mediaId: json['mediaId'] as int?,
      moduleCount: json['moduleCount'] as int?,
      sessionCount: json['sessionCount'] as int?,
      mrpPrice: json['mrpPrice'] as double?,
      salePrice: json['salePrice'] as double?,
      discountPrice: json['discountPrice'] as double?,
      shippingPrice: json['shippingPrice'] as double?,
      courseDescription: json['courseDescription'] as String?,
      mediaUniqueName: json['mediaUniqueName'] as String?,
      mediaPath: json['mediaPath'] as String?,
      quantity: json['quantity'] as int?,
      courseCode: json['courseCode'] as String?,
    );

Map<String, dynamic> _$CourseModelToJson(CourseModel instance) =>
    <String, dynamic>{
      'courseId': instance.courseId,
      'courseTypeId': instance.courseTypeId,
      'courseName': instance.courseName,
      'instructorName': instance.instructorName,
      'mediaId': instance.mediaId,
      'moduleCount': instance.moduleCount,
      'sessionCount': instance.sessionCount,
      'mrpPrice': instance.mrpPrice,
      'salePrice': instance.salePrice,
      'discountPrice': instance.discountPrice,
      'shippingPrice': instance.shippingPrice,
      'courseDescription': instance.courseDescription,
      'mediaUniqueName': instance.mediaUniqueName,
      'mediaPath': instance.mediaPath,
      'quantity': instance.quantity,
      'courseCode': instance.courseCode,
    };