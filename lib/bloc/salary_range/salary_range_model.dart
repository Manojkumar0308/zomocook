// To parse this JSON data, do
//
//     final salaryRangeModel = salaryRangeModelFromJson(jsonString);

import 'dart:convert';

SalaryRangeModel salaryRangeModelFromJson(String str) => SalaryRangeModel.fromJson(json.decode(str));

String salaryRangeModelToJson(SalaryRangeModel data) => json.encode(data.toJson());

class SalaryRangeModel {
  bool? status;
  String? message;
  List<SalaryRangeData>? data;

  SalaryRangeModel({
    this.status,
    this.message,
    this.data,
  });

  factory SalaryRangeModel.fromJson(Map<String, dynamic> json) => SalaryRangeModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<SalaryRangeData>.from(json["data"]!.map((x) => SalaryRangeData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class SalaryRangeData {
  int? id;
  int? salaryRangeFrom;
  int? salaryRangeTo;

  SalaryRangeData({
    this.id,
    this.salaryRangeFrom,
    this.salaryRangeTo,
  });

  factory SalaryRangeData.fromJson(Map<String, dynamic> json) => SalaryRangeData(
    id: json["id"],
    salaryRangeFrom: json["salary_range_from"],
    salaryRangeTo: json["salary_range_to"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "salary_range_from": salaryRangeFrom,
    "salary_range_to": salaryRangeTo,
  };
}
