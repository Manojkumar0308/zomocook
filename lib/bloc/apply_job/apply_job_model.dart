// To parse this JSON data, do
//
//     final applyJobModel = applyJobModelFromJson(jsonString);

import 'dart:convert';

ApplyJobModel applyJobModelFromJson(String str) => ApplyJobModel.fromJson(json.decode(str));

String applyJobModelToJson(ApplyJobModel data) => json.encode(data.toJson());

class ApplyJobModel {
  bool? status;
  String? message;

  ApplyJobModel({
    this.status,
    this.message,
  });

  factory ApplyJobModel.fromJson(Map<String, dynamic> json) => ApplyJobModel(
    status: json["status"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
  };
}
