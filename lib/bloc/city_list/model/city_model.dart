class CityModel {
  final int id;
  final String name;
  final int? stateId;

  CityModel({required this.id, required this.name, required this.stateId});

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'],
      name: json['city_name'],
      stateId: json['state_id'],
    );
  }
}
