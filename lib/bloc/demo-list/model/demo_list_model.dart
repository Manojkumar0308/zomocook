// To parse this JSON data, do
//
//     final demoListModel = demoListModelFromJson(jsonString);

import 'dart:convert';

DemoListModel demoListModelFromJson(String str) => DemoListModel.fromJson(json.decode(str));

String demoListModelToJson(DemoListModel data) => json.encode(data.toJson());

class DemoListModel {
  bool? status;
  String? message;
  List<DemoListData>? data;

  DemoListModel({
    this.status,
    this.message,
    this.data,
  });

  factory DemoListModel.fromJson(Map<String, dynamic> json) => DemoListModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<DemoListData>.from(json["data"]!.map((x) => DemoListData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class DemoListData {
  dynamic id;
  String? jobTitle;
  String? image;
  String? positionName;
  String? stateName;
  String? cityName;
  String? demoTime;
  String? demoDate;

  DemoListData({
    this.id,
    this.jobTitle,
    this.image,
    this.positionName,
    this.stateName,
    this.cityName,
    this.demoTime,
    this.demoDate,
  });

  factory DemoListData.fromJson(Map<String, dynamic> json) => DemoListData(
    id: json["id"] ?? "",
    jobTitle: json["job_title"]?? "",
    image: json["image"] ?? "",
    positionName: json["position_name"] ?? "",
    stateName: json["state_name"] ?? "",
    cityName: json["city_name"] ?? "",
    demoTime: json["demo_time"] ?? "",
    demoDate: json["demo_date"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "job_title": jobTitle,
    "image":image,
    "position_name": positionName,
    "state_name": stateName,
    "city_name": cityName,
    "demo_time": demoTime,
    "demo_date": demoDate,
  };
}
