class VbsBannerImageResponseModel {
  BannerImageList? bannerImageList;

  VbsBannerImageResponseModel({this.bannerImageList});

  factory VbsBannerImageResponseModel.fromJson(Map<String, dynamic> json) {
    return VbsBannerImageResponseModel(
      bannerImageList: json['bannerImageList'] != null
          ? BannerImageList.fromJson(json['bannerImageList'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bannerImageList': bannerImageList?.toJson(),
    };
  }
}

class BannerImageList {
  List<ImageList>? imageList;
  int? id;
  dynamic message;

  BannerImageList({this.imageList, this.id, this.message});

  factory BannerImageList.fromJson(Map<String, dynamic> json) {
    return BannerImageList(
      imageList: json['imageList'] != null
          ? List<ImageList>.from(
          json['imageList'].map((i) => ImageList.fromJson(i)))
          : null,
      id: json['id'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'imageList': imageList?.map((i) => i.toJson()).toList(),
      'id': id,
      'message': message,
    };
  }
}

class ImageList {
  int? id;
  String? imageUrl;

  ImageList({this.id, this.imageUrl});

  factory ImageList.fromJson(Map<String, dynamic> json) {
    return ImageList(
      id: json['id'],
      imageUrl: json['imageUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'imageUrl': imageUrl,
    };
  }
}
