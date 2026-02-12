// To parse this JSON data, do
//
//     final delReasonModel = delReasonModelFromJson(jsonString);

import 'dart:convert';

DelReasonModel delReasonModelFromJson(String str) => DelReasonModel.fromJson(json.decode(str));

String delReasonModelToJson(DelReasonModel data) => json.encode(data.toJson());

class DelReasonModel {
  bool? status;
  String? message;
  List<Datum>? data;

  DelReasonModel({
    this.status,
    this.message,
    this.data,
  });

  factory DelReasonModel.fromJson(Map<String, dynamic> json) => DelReasonModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  String? reason;

  Datum({
    this.reason,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    reason: json["reason"],
  );

  Map<String, dynamic> toJson() => {
    "reason": reason,
  };
}
