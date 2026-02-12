// To parse this JSON data, do
//
//     final workExperienceLoadModel = workExperienceLoadModelFromJson(jsonString);

import 'dart:convert';

WorkExperienceLoadModel workExperienceLoadModelFromJson(String str) =>
    WorkExperienceLoadModel.fromJson(json.decode(str));

String workExperienceLoadModelToJson(WorkExperienceLoadModel data) =>
    json.encode(data.toJson());

class WorkExperienceLoadModel {
  bool? status;
  String? tab;
  Data? data;

  WorkExperienceLoadModel({this.status, this.tab, this.data});

  factory WorkExperienceLoadModel.fromJson(Map<String, dynamic> json) =>
      WorkExperienceLoadModel(
        status: json["status"],
        tab: json["tab"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "tab": tab,
    "data": data?.toJson(),
  };
}

class Data {
  Candidate? candidate;
  List<Experience>? workExperiences;
  List<Experience>? eduExperiences;
  List<WorkplaceTypeList>? workplaceTypeList;
  List<PositionList>? positionList;

  Data({
    this.candidate,
    this.workExperiences,
    this.eduExperiences,
    this.workplaceTypeList,
    this.positionList,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    candidate: json["candidate"] == null
        ? null
        : Candidate.fromJson(json["candidate"]),
    workExperiences: json["work_experiences"] == null
        ? []
        : List<Experience>.from(
            json["work_experiences"]!.map((x) => Experience.fromJson(x)),
          ),
    eduExperiences: json["edu_experiences"] == null
        ? []
        : List<Experience>.from(
            json["edu_experiences"]!.map((x) => Experience.fromJson(x)),
          ),
    workplaceTypeList: json["workplace_type_list"] == null
        ? []
        : List<WorkplaceTypeList>.from(
            json["workplace_type_list"]!.map(
              (x) => WorkplaceTypeList.fromJson(x),
            ),
          ),
    positionList: json["position_list"] == null
        ? []
        : List<PositionList>.from(
            json["position_list"]!.map((x) => PositionList.fromJson(x)),
          ),
  );

  Map<String, dynamic> toJson() => {
    "candidate": candidate?.toJson(),
    "work_experiences": workExperiences == null
        ? []
        : List<dynamic>.from(workExperiences!.map((x) => x.toJson())),
    "edu_experiences": eduExperiences == null
        ? []
        : List<dynamic>.from(eduExperiences!.map((x) => x.toJson())),
    "workplace_type_list": workplaceTypeList == null
        ? []
        : List<dynamic>.from(workplaceTypeList!.map((x) => x.toJson())),
    "position_list": positionList == null
        ? []
        : List<dynamic>.from(positionList!.map((x) => x.toJson())),
  };
}

class Experience {
  String? type;
  String? title;
  String? detail;
  String? position;
  String? fromDuration;
  String? toDuration;

  Experience({
    this.type,
    this.title,
    this.detail,
    this.position,
    this.fromDuration,
    this.toDuration,
  });

  factory Experience.fromJson(Map<String, dynamic> json) => Experience(
    type: json["type"],
    title: json["title"],
    detail: json["detail"],
    position: json["position"],
    fromDuration: json["from_duration"],
    toDuration: json["to_duration"],
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "title": title,
    "detail": detail,
    "position": position,
    "from_duration": fromDuration,
    "to_duration": toDuration,
  };
}

class PositionList {
  int? id;
  String? name;

  PositionList({this.id, this.name});

  factory PositionList.fromJson(Map<String, dynamic> json) =>
      PositionList(id: json["id"], name: json["position_name"]);

  Map<String, dynamic> toJson() => {"id": id, "position_name": name};
}

class WorkplaceTypeList {
  int? id;
  String? name;

  WorkplaceTypeList({this.id, this.name});

  factory WorkplaceTypeList.fromJson(Map<String, dynamic> json) =>
      WorkplaceTypeList(id: json["id"], name: json["category_name"]);

  Map<String, dynamic> toJson() => {"id": id, "category_name": name};
}

class Candidate {
  String? prevCompanyName;
  String? prevWorkplaceType;
  String? prevRole;
  String? prevWorkDurationType;
  String? prevWorkDuration;
  String? prevReason;

  Candidate({
    this.prevCompanyName,
    this.prevWorkplaceType,
    this.prevRole,
    this.prevWorkDurationType,
    this.prevWorkDuration,
    this.prevReason,
  });

  factory Candidate.fromJson(Map<String, dynamic> json) => Candidate(
    prevCompanyName: json["prev_company_name"],
    prevWorkplaceType: json["prev_workplace_type"],
    prevRole: json["prev_role"],
    prevWorkDurationType: json["prev_work_duration_type"],
    prevWorkDuration: json["prev_work_duration"],
    prevReason: json["prev_reason"],
  );

  Map<String, dynamic> toJson() => {
    "prev_company_name": prevCompanyName,
    "prev_workplace_type": prevWorkplaceType,
    "prev_role": prevRole,
    "prev_work_duration_type": prevWorkDurationType,
    "prev_work_duration": prevWorkDuration,
    "prev_reason": prevReason,
  };
}
