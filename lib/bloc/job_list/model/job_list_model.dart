// To parse this JSON data, do
//
//     final jobListModel = jobListModelFromJson(jsonString);

import 'dart:convert';

JobListModel jobListModelFromJson(String str) => JobListModel.fromJson(json.decode(str));

String jobListModelToJson(JobListModel data) => json.encode(data.toJson());

class JobListModel {
  dynamic status;
  dynamic message;
  dynamic count;
  List<Datum>? data;

  JobListModel({
    this.status,
    this.message,
    this.data,
    this.count,
  });

  factory JobListModel.fromJson(Map<String, dynamic> json) => JobListModel(
    status: json["status"],
    message: json["message"],
    count: json["count"],
    data: json["data"] == null
        ? []
        : List<Datum>.from(
        json["data"].map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "count": count,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
  };

  /// 🔥 IMPORTANT: copyWith
  JobListModel copyWith({
    dynamic status,
    dynamic message,
    dynamic count,
    List<Datum>? data,
  }) {
    return JobListModel(
      status: status ?? this.status,
      message: message ?? this.message,
      count: count ?? this.count,
      data: data ?? this.data,
    );
  }
}

class Datum {
  dynamic id;
  dynamic image;
  dynamic isJobSaved;
  dynamic jobCode;
  dynamic status;
  dynamic jobId;
  dynamic jobPositionId;
  dynamic outletName;
  dynamic facilityName;
  dynamic jobTitle;
  dynamic jobCategory;
  dynamic state;
  dynamic city;
  dynamic jobPosition;
  dynamic noOfVacancy;
  dynamic jobType;
  dynamic joiningType;
  List<String>? mealPreferences;
  List<String>? foodPreferences;
  dynamic joiningDeadlineDate;
  dynamic price;
  dynamic salaryRange;
  dynamic experienceRange;
  dynamic createdAt;

  Datum({
    this.id,
    this.image,
    this.isJobSaved,
    this.jobCode,
    this.status,
    this.jobId,
    this.jobPositionId,
    this.outletName,
    this.facilityName,
    this.jobTitle,
    this.jobCategory,
    this.state,
    this.city,
    this.jobPosition,
    this.noOfVacancy,
    this.jobType,
    this.joiningType,
    this.mealPreferences,
    this.foodPreferences,
    this.joiningDeadlineDate,
    this.price,
    this.salaryRange,
    this.experienceRange,
    this.createdAt,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    image: json["image"],
    isJobSaved: json["is_job_saved"],
    jobCode: json["job_code"],
    status: json["status"],
    jobId: json["job_id"],
    jobPositionId: json["job_position_id"],
    outletName: json["outlet_name"],
    facilityName: json["facility_name"],
    jobTitle: json["job_title"],
    jobCategory: json["job_category"],
    state: json["state"],
    city: json["city"],
    jobPosition: json["job_position"],
    noOfVacancy: json["no_of_vacancy"],
    jobType: json["job_type"],
    joiningType: json["joining_type"],
    mealPreferences: json["meal_preferences"] == null
        ? []
        : List<String>.from(json["meal_preferences"]),
    foodPreferences: json["food_preferences"] == null
        ? []
        : List<String>.from(json["food_preferences"]),
    joiningDeadlineDate: json["joining_deadline_date"],
    price: json["price"],
    salaryRange: json["salary_range"],
    experienceRange: json["experience_range"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
    "id":id,
    "image": image,
    "is_job_saved": isJobSaved,
    "job_code": jobCode,
    "status": status,
    "job_id": jobId,
    "job_position_id": jobPositionId,
    "outlet_name": outletName,
    "facility_name": facilityName,
    "job_title": jobTitle,
    "job_category": jobCategory,
    "state": state,
    "city": city,
    "job_position": jobPosition,
    "no_of_vacancy":noOfVacancy,
    "job_type": jobType,
    "joining_type": joiningType,
    "meal_preferences": mealPreferences ?? [],
    "food_preferences": foodPreferences ?? [],
    "joining_deadline_date": joiningDeadlineDate,
    "price": price,
    "salary_range": salaryRange,
    "experience_range": experienceRange,
    "created_at": createdAt,
  };
}
