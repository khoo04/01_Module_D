class CountryModel {
  final String name;
  final String code;
  final List<String> topics;

  CountryModel({required this.name, required this.code, required this.topics});

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      name: json['name'],
      code: json['code'],
      topics: List<String>.from(json['topics']),
    );
  }
}
