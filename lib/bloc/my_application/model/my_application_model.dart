// To parse this JSON data, do
//
//     final myApplicationModel = myApplicationModelFromJson(jsonString);

import 'dart:convert';

MyApplicationModel myApplicationModelFromJson(String str) => MyApplicationModel.fromJson(json.decode(str));

String myApplicationModelToJson(MyApplicationModel data) => json.encode(data.toJson());

class MyApplicationModel {
  bool? status;
  String? message;
  List<MyApplicationData>? data;

  MyApplicationModel({
    this.status,
    this.message,
    this.data,
  });

  factory MyApplicationModel.fromJson(Map<String, dynamic> json) => MyApplicationModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<MyApplicationData>.from(json["data"]!.map((x) => MyApplicationData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class MyApplicationData {
  int? id;
  String? jobTitle;
  dynamic jobId;
  dynamic jobPositionTableId;
  dynamic price;
  dynamic jobCode;
  dynamic outletName;
  dynamic salaryRange;
  dynamic jobPositionId;
  String? positionName;
  String? stateName;
  String? cityName;
  String? status;
  String? demoDate;
  String? demoTime;
  String? isRequestRescheduled;
  String? isDemoAccepted;

  MyApplicationData({
    this.id,
    this.jobTitle,
    this.price,
    this.jobPositionTableId,
    this.jobCode,this.outletName,this.salaryRange,
    this.jobId,
    this.jobPositionId,
    this.positionName,
    this.stateName,
    this.cityName,
    this.status,
    this.demoDate,
    this.demoTime,
    this.isRequestRescheduled,
    this.isDemoAccepted,
  });

  factory MyApplicationData.fromJson(Map<String, dynamic> json) => MyApplicationData(
    id: json["id"],
    jobPositionTableId: json["job_position_table_id"],
    price: json["price"],
    jobTitle: json["job_title"],
    jobCode: json["job_code"],
    outletName: json["outlet_name"],
    salaryRange: json["salary_range"],
    jobId: json["job_id"],
    jobPositionId: json["job_position_id"],
    positionName: json["position_name"],
    stateName: json["state_name"],
    cityName: json["city_name"],
    status: json["status"],
    demoDate: json["demo_date"],
    demoTime: json["demo_time"],
    isRequestRescheduled: json["is_request_rescheduled"],
    isDemoAccepted: json["is_demo_accepted"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "job_title": jobTitle,
    "job_id": jobId,
    "job_position_id": jobPositionId,
    "position_name": positionName,
    "state_name": stateName,
    "city_name": cityName,
    "status": status,
    "demo_date": demoDate,
    "demo_time": demoTime,
    "is_request_rescheduled": isRequestRescheduled,
    "is_demo_accepted": isDemoAccepted,
  };
}
