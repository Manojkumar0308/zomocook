// To parse this JSON data, do
//
//     final demoDetailModel = demoDetailModelFromJson(jsonString);

import 'dart:convert';

DemoDetailModel demoDetailModelFromJson(String str) => DemoDetailModel.fromJson(json.decode(str));

String demoDetailModelToJson(DemoDetailModel data) => json.encode(data.toJson());

class DemoDetailModel {
  bool? status;
  String? message;
  Data? data;

  DemoDetailModel({
    this.status,
    this.message,
    this.data,
  });

  factory DemoDetailModel.fromJson(Map<String, dynamic> json) => DemoDetailModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
  };
}

class Data {
  dynamic id;
  String? jobTitle;
  String? image;
  String? positionName;
  String? stateName;
  String? cityName;
  DateTime? demoDate;
  String? demoTime;
  String? contactName;
  String? contactPhoneNo;
  String? contactAddress;
  String? isRequestRescheduled;
  String? isDemoAccepted;

  Data({
    this.id,
    this.jobTitle,
    this.image,
    this.positionName,
    this.stateName,
    this.cityName,
    this.demoDate,
    this.demoTime,
    this.contactName,
    this.contactPhoneNo,
    this.contactAddress,
    this.isRequestRescheduled,
    this.isDemoAccepted,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    jobTitle: json["job_title"],
    image: json["image"],
    positionName: json["position_name"],
    stateName: json["state_name"],
    cityName: json["city_name"],
    demoDate: json["demo_date"] == null ? null : DateTime.parse(json["demo_date"]),
    demoTime: json["demo_time"],
    contactName: json["contact_name"],
    contactPhoneNo: json["contact_phone_no"],
    contactAddress: json["contact_address"],
    isRequestRescheduled: json["is_request_rescheduled"],
    isDemoAccepted: json["is_demo_accepted"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "job_title": jobTitle,
    "position_name": positionName,
    "state_name": stateName,
    "city_name": cityName,
    "demo_date": "${demoDate!.year.toString().padLeft(4, '0')}-${demoDate!.month.toString().padLeft(2, '0')}-${demoDate!.day.toString().padLeft(2, '0')}",
    "demo_time": demoTime,
    "contact_name": contactName,
    "contact_phone_no": contactPhoneNo,
    "contact_address": contactAddress,
    "is_request_rescheduled": isRequestRescheduled,
    "is_demo_accepted": isDemoAccepted,
  };
}
