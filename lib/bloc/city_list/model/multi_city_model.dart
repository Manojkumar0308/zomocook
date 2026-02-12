class City {
  final int id;
  final String name;
  final int stateId;

  City({
    required this.id,
    required this.name,
    required this.stateId,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id'],
      name: json['city_name'],
      stateId: json['state_id'],
    );
  }
}
