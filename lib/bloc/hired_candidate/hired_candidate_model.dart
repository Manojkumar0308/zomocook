// To parse this JSON data, do
//
//     final hiredCandidateModel = hiredCandidateModelFromJson(jsonString);

import 'dart:convert';

HiredCandidateModel hiredCandidateModelFromJson(String str) => HiredCandidateModel.fromJson(json.decode(str));

String hiredCandidateModelToJson(HiredCandidateModel data) => json.encode(data.toJson());

class HiredCandidateModel {
  bool? status;
  List<HiredCandidateData>? data;
  String? message;

  HiredCandidateModel({
    this.status,
    this.data,
    this.message,
  });

  factory HiredCandidateModel.fromJson(Map<String, dynamic> json) => HiredCandidateModel(
    status: json["status"],
    data: json["data"] == null ? [] : List<HiredCandidateData>.from(json["data"]!.map((x) => HiredCandidateData.fromJson(x))),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "message": message,
  };
}

class HiredCandidateData {
  String? name;
  String? profileImage;
  String? cityName;
  String? stateName;
  String? jobPosition;

  HiredCandidateData({
    this.name,
    this.profileImage,
    this.cityName,
    this.stateName,
    this.jobPosition,
  });

  factory HiredCandidateData.fromJson(Map<String, dynamic> json) => HiredCandidateData(
    name: json["name"],
    profileImage: json["profile_image"],
    cityName: json["city_name"],
    stateName: json["state_name"],
    jobPosition: json["job_position"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "profile_image": profileImage,
    "city_name": cityName,
    "state_name": stateName,
    "job_position": jobPosition,
  };
}
