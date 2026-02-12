// To parse this JSON data, do
//
//     final jobApplicationStageModel = jobApplicationStageModelFromJson(jsonString);

import 'dart:convert';

JobApplicationStageModel jobApplicationStageModelFromJson(String str) => JobApplicationStageModel.fromJson(json.decode(str));

String jobApplicationStageModelToJson(JobApplicationStageModel data) => json.encode(data.toJson());

class JobApplicationStageModel {
  bool? status;
  String? message;
  List<JobStatusData>? data;

  JobApplicationStageModel({
    this.status,
    this.message,
    this.data,
  });

  factory JobApplicationStageModel.fromJson(Map<String, dynamic> json) => JobApplicationStageModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<JobStatusData>.from(json["data"]!.map((x) => JobStatusData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class JobStatusData {
  String? stage;
  String? message;

  JobStatusData({
    this.stage,
    this.message,
  });

  factory JobStatusData.fromJson(Map<String, dynamic> json) => JobStatusData(
    stage: json["stage"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "stage": stage,
    "message": message,
  };
}
