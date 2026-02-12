// To parse this JSON data, do
//
//     final demoRescheduleModel = demoRescheduleModelFromJson(jsonString);

import 'dart:convert';

DemoRescheduleModel demoRescheduleModelFromJson(String str) => DemoRescheduleModel.fromJson(json.decode(str));

String demoRescheduleModelToJson(DemoRescheduleModel data) => json.encode(data.toJson());

class DemoRescheduleModel {
  bool? status;
  String? message;

  DemoRescheduleModel({
    this.status,
    this.message,
  });

  factory DemoRescheduleModel.fromJson(Map<String, dynamic> json) => DemoRescheduleModel(
    status: json["status"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
  };
}
