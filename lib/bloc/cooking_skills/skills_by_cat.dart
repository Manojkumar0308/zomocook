// To parse this JSON data, do
//
//     final skillsByCatModel = skillsByCatModelFromJson(jsonString);

import 'dart:convert';

SkillsByCatModel skillsByCatModelFromJson(String str) => SkillsByCatModel.fromJson(json.decode(str));

String skillsByCatModelToJson(SkillsByCatModel data) => json.encode(data.toJson());

class SkillsByCatModel {
  bool? status;
  List<Datum>? data;

  SkillsByCatModel({
    this.status,
    this.data,
  });

  factory SkillsByCatModel.fromJson(Map<String, dynamic> json) => SkillsByCatModel(
    status: json["status"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  int? id;
  String? skillName;

  Datum({
    this.id,
    this.skillName,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    skillName: json["skill_name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "skill_name": skillName,
  };
}
