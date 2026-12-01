class VbsBannerResponseModel {
  final BannerModel? bannerModel;
  final String? message;

  VbsBannerResponseModel({this.bannerModel, this.message});

  factory VbsBannerResponseModel.fromJson(Map<String, dynamic> data) =>
      _$VbsBannerResponseModelFromJson(data);

  Map<String, dynamic> toJson() => _$VbsBannerResponseModelToJson(this);
}

VbsBannerResponseModel _$VbsBannerResponseModelFromJson(
    Map<String, dynamic> json) =>
    VbsBannerResponseModel(
      bannerModel: json['bannerModel'] == null
          ? null
          : BannerModel.fromJson(
          json['bannerModel'] as Map<String, dynamic>),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$VbsBannerResponseModelToJson(
    VbsBannerResponseModel instance) =>
    <String, dynamic>{
      'bannerModel': instance.bannerModel,
      'message': instance.message,
    };

class BannerModel {
  final int? bannerId;
  final String? bannerCode;
  final String? bannerName;
  final int? storeId;
  final List<SliderBanners>? sliderBanners;

  BannerModel({
    this.bannerId,
    this.bannerCode,
    this.bannerName,
    this.storeId,
    this.sliderBanners,
  });

  factory BannerModel.fromJson(Map<String, dynamic> data) =>
      _$BannerModelFromJson(data);

  Map<String, dynamic> toJson() => _$BannerModelToJson(this);
}

BannerModel _$BannerModelFromJson(Map<String, dynamic> json) =>
    BannerModel(
      bannerId: json['bannerId'] as int?,
      bannerCode: json['bannerCode'] as String?,
      bannerName: json['bannerName'] as String?,
      storeId: json['storeId'] as int?,
      sliderBanners: (json['sliderBanners'] as List<dynamic>?)
          ?.map((e) => SliderBanners.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BannerModelToJson(BannerModel instance) =>
    <String, dynamic>{
      'bannerId': instance.bannerId,
      'bannerCode': instance.bannerCode,
      'bannerName': instance.bannerName,
      'storeId': instance.storeId,
      'sliderBanners': instance.sliderBanners?.map((e) => e.toJson()).toList(),
    };

class SliderBanners {
  final int? bannerId;
  final String? mediaUniqueName;
  final String? mediaPath;

  SliderBanners({
    this.bannerId,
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
      mediaUniqueName: json['mediaUniqueName'] as String?,
      mediaPath: json['mediaPath'] as String?,
    );

Map<String, dynamic> _$SliderBannersToJson(SliderBanners instance) =>
    <String, dynamic>{
      'bannerId': instance.bannerId,
      'mediaUniqueName': instance.mediaUniqueName,
      'mediaPath': instance.mediaPath,
    };