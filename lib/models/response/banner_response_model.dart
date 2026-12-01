class BannerResponseModel {
  final BannerModel? bannerModel;
  final String? errorCode;
  final String? errorMessage;
  final int? id;
  final String? message;
  final bool? result;

  BannerResponseModel(
      {
        this.bannerModel,
        this.errorCode,
        this.errorMessage,
        this.id,
        this.message,
        this.result
      });

  factory BannerResponseModel.fromJson(Map<String, dynamic> data) =>
      _$BannerResponseFromJson(data);

  Map<String, dynamic> toJson() => _$BannerResponseToJson(this);
}

BannerResponseModel _$BannerResponseFromJson(Map<String, dynamic> json) =>
    BannerResponseModel(
      bannerModel: json['bannerModel'] == null
          ? null
          : BannerModel.fromJson(json['bannerModel'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String?,
      errorMessage: json['errorMessage'] as String?,
      id: json['id'] as int?,
      message: json['message'] as String?,
      result: json['result'] as bool?,
    );

Map<String, dynamic> _$BannerResponseToJson(BannerResponseModel instance) =>
    <String, dynamic>{
      'booleanModel': instance.bannerModel,
      'errorCode': instance.errorCode,
      'errorMessage': instance.errorMessage,
      'message': instance.message,
      'id': instance.id,
      'result': instance.result,
    };

class BannerModel {
  final List<SliderBanners>? sliderBanners;
  BannerModel({this.sliderBanners});

  factory BannerModel.fromJson(Map<String, dynamic> data) =>
      _$BooleanModelFromJson(data);

  Map<String, dynamic> toJson() => _$BooleanModelToJson(this);
}

BannerModel _$BooleanModelFromJson(Map<String, dynamic> json) =>
    BannerModel(
      sliderBanners: (json['sliderBanners'] as List<dynamic>?)
          ?.map((e) => SliderBanners.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BooleanModelToJson(BannerModel instance) =>
    <String, dynamic>{
      'sliderBanners': instance.sliderBanners?.map((e) => e.toJson()).toList(),
    };

class SliderBanners {
  final int? bannerId;
  final String? bannerLink;
  final int? displayNumber;
  final int? bannerImageId;
  final String? description;
  final int? mediaId;
  final String? mediaDisplayName;
  final String? mediaUniqueName;
  final String? mediaPath;

  SliderBanners({
    this.bannerId,
    this.bannerLink,
    this.displayNumber,
    this.bannerImageId,
    this.description,
    this.mediaId,
    this.mediaDisplayName,
    this.mediaUniqueName,
    this.mediaPath,
  });

  factory SliderBanners.fromJson(Map<String, dynamic> data) =>
      _$SliderBannersFromJson(data);

  Map<String, dynamic> toJson() => _$SliderBannersToJson(this);
}

SliderBanners _$SliderBannersFromJson(Map<String, dynamic> json) =>
    SliderBanners(
      bannerId: json['bannerId'] as int?,
      bannerLink: json['bannerLink'] as String?,
      displayNumber: json['displayNumber'] as int?,
      bannerImageId: json['bannerImageId'] as int?,
      description: json['description'] as String?,
      mediaId: json['mediaId'] as int?,
      mediaDisplayName: json['mediaDisplayName'] as String?,
      mediaUniqueName: json['mediaUniqueName'] as String?,
      mediaPath: json['mediaPath'] as String?,
    );

Map<String, dynamic> _$SliderBannersToJson(SliderBanners instance) =>
    <String, dynamic>{
      'bannerId': instance.bannerId,
      'bannerLink': instance.bannerLink,
      'displayNumber': instance.displayNumber,
      'bannerImageId': instance.bannerImageId,
      'description': instance.description,
      'mediaId': instance.mediaId,
      'mediaDisplayName': instance.mediaDisplayName,
      'mediaUniqueName': instance.mediaUniqueName,
      'mediaPath': instance.mediaPath,
    };