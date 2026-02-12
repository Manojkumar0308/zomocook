// To parse this JSON data, do
//
//     final jobPositionModel = jobPositionModelFromJson(jsonString);

import 'dart:convert';

JobPositionModel jobPositionModelFromJson(String str) => JobPositionModel.fromJson(json.decode(str));

String jobPositionModelToJson(JobPositionModel data) => json.encode(data.toJson());

class JobPositionModel {
  bool? status;
  String? message;
  List<JobPositionData>? data;

  JobPositionModel({
    this.status,
    this.message,
    this.data,
  });

  factory JobPositionModel.fromJson(Map<String, dynamic> json) => JobPositionModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<JobPositionData>.from(json["data"]!.map((x) => JobPositionData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class JobPositionData {
  int? id;
  String? positionName;

  JobPositionData({
    this.id,
    this.positionName,
  });

  factory JobPositionData.fromJson(Map<String, dynamic> json) => JobPositionData(
    id: json["id"],
    positionName: json["position_name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "position_name": positionName,
  };
}
