// To parse this JSON data, do
//
//     final jobCountModel = jobCountModelFromJson(jsonString);

import 'dart:convert';

JobCountModel jobCountModelFromJson(String str) => JobCountModel.fromJson(json.decode(str));

String jobCountModelToJson(JobCountModel data) => json.encode(data.toJson());

class JobCountModel {
  bool? status;
  int? savedJobsCount;
  int? allJobsCount;
  int? recommendedJobsCount;
  List<JobCategory>? jobCategories;
  String? message;

  JobCountModel({
    this.status,
    this.savedJobsCount,
    this.allJobsCount,
    this.recommendedJobsCount,
    this.jobCategories,
    this.message,
  });

  factory JobCountModel.fromJson(Map<String, dynamic> json) => JobCountModel(
    status: json["status"],
    savedJobsCount: json["saved_jobs_count"],
    allJobsCount: json["all_jobs_count"],
    recommendedJobsCount: json["recommended_jobs_count"],
    jobCategories: json["job_categories"] == null ? [] : List<JobCategory>.from(json["job_categories"]!.map((x) => JobCategory.fromJson(x))),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "saved_jobs_count": savedJobsCount,
    "all_jobs_count": allJobsCount,
    "recommended_jobs_count": recommendedJobsCount,
    "job_categories": jobCategories == null ? [] : List<dynamic>.from(jobCategories!.map((x) => x.toJson())),
    "message": message,
  };
}

class JobCategory {
  int? id;
  String? name;
  int? jobsCount;

  JobCategory({
    this.id,
    this.name,
    this.jobsCount,
  });

  factory JobCategory.fromJson(Map<String, dynamic> json) => JobCategory(
    id: json["id"],
    name: json["name"],
    jobsCount: json["jobs_count"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "jobs_count": jobsCount,
  };
}
