class CountryResponseModel {
  List<Country>? countryList;

  CountryResponseModel({this.countryList});

  factory CountryResponseModel.fromJson(Map<String, dynamic> json) {
    return CountryResponseModel(
      countryList: (json['list'] as List).map((i) => Country.fromJson(i)).toList(),
    );
  }
}

class Country {
  int? id;
  String? text;

  Country({this.id, this.text});

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      id: json['id'],
      text: json['text'],
    );
  }
}
