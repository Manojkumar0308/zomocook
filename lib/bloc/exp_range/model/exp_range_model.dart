// To parse this JSON data, do
//
//     final experienceRangeModel = experienceRangeModelFromJson(jsonString);

import 'dart:convert';

ExperienceRangeModel experienceRangeModelFromJson(String str) => ExperienceRangeModel.fromJson(json.decode(str));

String experienceRangeModelToJson(ExperienceRangeModel data) => json.encode(data.toJson());

class ExperienceRangeModel {
  bool? status;
  String? message;
  List<ExperienceRangeData>? data;

  ExperienceRangeModel({
    this.status,
    this.message,
    this.data,
  });

  factory ExperienceRangeModel.fromJson(Map<String, dynamic> json) => ExperienceRangeModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<ExperienceRangeData>.from(json["data"]!.map((x) => ExperienceRangeData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class ExperienceRangeData {
  int? id;
  int? experienceFrom;
  int? experienceTo;
  String? type;

  ExperienceRangeData({
    this.id,
    this.experienceFrom,
    this.experienceTo,
    this.type,
  });

  factory ExperienceRangeData.fromJson(Map<String, dynamic> json) => ExperienceRangeData(
    id: json["id"],
    experienceFrom: json["experience_from"],
    experienceTo: json["experience_to"],
    type:json["type"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "experience_from": experienceFrom,
    "experience_to": experienceTo,
    "type": type,
  };
}


