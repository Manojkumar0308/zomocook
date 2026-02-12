import 'dart:convert';

JobProfileModel jobProfileModelFromJson(String str) =>
    JobProfileModel.fromJson(json.decode(str));

String jobProfileModelToJson(JobProfileModel data) =>
    json.encode(data.toJson());

class JobProfileModel {
  final bool? status;
  final String? tab;
  final JobData? data;

  JobProfileModel({
    this.status,
    this.tab,
    this.data,
  });

  factory JobProfileModel.fromJson(Map<String, dynamic> json) =>
      JobProfileModel(
        status: json["status"],
        tab: json["tab"],
        data: json["data"] == null
            ? null
            : JobData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "tab": tab,
    "data": data?.toJson(),
  };
}

class JobData {
  final Candidate? candidate;

  JobData({this.candidate});

  factory JobData.fromJson(Map<String, dynamic> json) => JobData(
    candidate: json["candidate"] == null
        ? null
        : Candidate.fromJson(json["candidate"]),
  );

  Map<String, dynamic> toJson() => {
    "candidate": candidate?.toJson(),
  };
}

class Candidate {
  final String? totalExperience;
  final String? experienceType;
  final String? currentSalary;
  final String? expectedSalary;

  final List<JobCategory>? jobCategory;
  final List<JobType>? jobType;
  final List<PreferredCity>? preferredCities;
  final List<JobPosition>? jobPositions;

  Candidate({
    this.totalExperience,
    this.experienceType,
    this.currentSalary,
    this.expectedSalary,
    this.jobCategory,
    this.jobType,
    this.preferredCities,
    this.jobPositions,
  });

  factory Candidate.fromJson(Map<String, dynamic> json) => Candidate(
    totalExperience: json["total_experience"],
    experienceType: json["experience_type"],
    currentSalary: json["current_salary"],
    expectedSalary: json["expected_salary"],
    jobCategory: json["job_category"] == null
        ? []
        : List<JobCategory>.from(
        json["job_category"].map((x) => JobCategory.fromJson(x))),
    jobType: json["job_type"] == null
        ? []
        : List<JobType>.from(
        json["job_type"].map((x) => JobType.fromJson(x))),
    preferredCities: json["preferred_cities"] == null
        ? []
        : List<PreferredCity>.from(
        json["preferred_cities"]
            .map((x) => PreferredCity.fromJson(x))),
    jobPositions: json["job_positions"] == null
        ? []
        : List<JobPosition>.from(
        json["job_positions"]
            .map((x) => JobPosition.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "total_experience": totalExperience,
    "experience_type": experienceType,
    "current_salary": currentSalary,
    "expected_salary": expectedSalary,
    "job_category":
    jobCategory?.map((e) => e.toJson()).toList(),
    "job_type": jobType?.map((e) => e.toJson()).toList(),
    "preferred_cities":
    preferredCities?.map((e) => e.toJson()).toList(),
    "job_positions":
    jobPositions?.map((e) => e.toJson()).toList(),
  };
}
class JobCategory {
  final int? id;
  final String? name;

  JobCategory({this.id, this.name});

  factory JobCategory.fromJson(Map<String, dynamic> json) =>
      JobCategory(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
  };
}

class JobType {
  final int? id;
  final String? jobType;

  JobType({this.id, this.jobType});

  factory JobType.fromJson(Map<String, dynamic> json) =>
      JobType(
        id: json["id"],
        jobType: json["job_type"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "job_type": jobType,
  };
}

class PreferredCity {
  final int? id;
  final String? cityName;

  PreferredCity({this.id, this.cityName});

  factory PreferredCity.fromJson(Map<String, dynamic> json) =>
      PreferredCity(
        id: json["id"],
        cityName: json["city_name"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "city_name": cityName,
  };
}

class JobPosition {
  final int? id;
  final String? positionName;

  JobPosition({this.id, this.positionName});

  factory JobPosition.fromJson(Map<String, dynamic> json) =>
      JobPosition(
        id: json["id"],
        positionName: json["position_name"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "position_name": positionName,
  };
}
