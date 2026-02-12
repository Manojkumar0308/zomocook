import 'dart:convert';
JobTypeModel jobTypeModelFromJson(String str) =>
    JobTypeModel.fromJson(json.decode(str));

String jobTypeModelToJson(JobTypeModel data) => json.encode(data.toJson());

/// Top-level model
class JobTypeModel {
  dynamic status;
  dynamic message;
  List<JobTypeData>? data;

  JobTypeModel({
    this.status,
    this.message,
    this.data,
  });

  factory JobTypeModel.fromJson(Map<String, dynamic> json) => JobTypeModel(
    status: json['status'],
    message: json['message'],
    data: json['data'] == null
        ? []
        : List<JobTypeData>.from(
        json['data'].map((x) => JobTypeData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    'message': message,
    'data': data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

/// Individual job type data
class JobTypeData {
  dynamic id;
  dynamic jobType;

  JobTypeData({
    this.id,
    this.jobType,
  });

  factory JobTypeData.fromJson(Map<String, dynamic> json) => JobTypeData(
    id: json['id'],
    jobType: json['job_type'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'job_type': jobType,
  };
}
