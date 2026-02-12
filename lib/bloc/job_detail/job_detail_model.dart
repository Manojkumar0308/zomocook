import 'dart:convert';

JobDetailModel jobDetailModelFromJson(String str) =>
    JobDetailModel.fromJson(json.decode(str));

String jobDetailModelToJson(JobDetailModel data) =>
    json.encode(data.toJson());

class JobDetailModel {
  final bool status;
  final String message;
  final Data? data;

  JobDetailModel({
    required this.status,
    required this.message,
    this.data,
  });

  factory JobDetailModel.fromJson(Map<String, dynamic> json) {
    return JobDetailModel(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: json['data'] == null ? null : Data.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'message': message,
    'data': data?.toJson(),
  };
}

class Data {
  final int? jobId;
  final int? jobTypeId;
  final String? image;
  final int? jobCategoryId;
  final int? jobPositionId;
  final int? jobPositionTableId;

  final String jobTitle;
  final String overview;
  final String responsibilities;
  final String requirements;
  final String benefits;

  final String jobCategory;
  final String state;
  final String city;
  final String outlet;
  final String event;

  final String servingTime;
  final String basicFacility;
  final String jobPosition;
  final String jobType;
  final String joiningType;

  final DateTime? joiningDeadlineDate;

  final int noOfVacancy;
  final String price;
  final String salaryRange;
  final String experienceRange;

  final dynamic allowedLeave;
  final String menuDetails;

  final List<String> mealPreferences;
  final List<String> foodPreferences;
  final List<String> cookingCategories;
  final List<String> benefitList;
  final List<String> otherFacilities;

  final DateTime? createdAt;

  Data({
    required this.jobId,
    required this.jobTypeId,
    this.image,
    required this.jobCategoryId,
    required this.jobPositionId,
    required this.jobPositionTableId,
    required this.jobTitle,
    required this.overview,
    required this.responsibilities,
    required this.requirements,
    required this.benefits,
    required this.jobCategory,
    required this.state,
    required this.city,
    required this.outlet,
    required this.event,
    required this.servingTime,
    required this.basicFacility,
    required this.jobPosition,
    required this.jobType,
    required this.joiningType,
    required this.joiningDeadlineDate,
    required this.noOfVacancy,
    required this.price,
    required this.salaryRange,
    required this.experienceRange,
    required this.allowedLeave,
    required this.menuDetails,
    required this.mealPreferences,
    required this.foodPreferences,
    required this.cookingCategories,
    required this.benefitList,
    required this.otherFacilities,
    required this.createdAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      jobId: json['job_id'] ?? 0,
      jobTypeId: json['job_type_id'] ?? 0,
      image: json["image"],
      jobCategoryId: json['job_category_id'] ?? 0,
      jobPositionId: json['job_position_id'] ?? 0,
      jobPositionTableId: json['job_position_table_id'] ?? 0,

      jobTitle: json['job_title'] ?? '',
      overview: json['overview'] ?? '',
      responsibilities: json['responsibilities'] ?? '',
      requirements: json['requirements'] ?? '',
      benefits: json['benefits'] ?? '',

      jobCategory: json['job_category'] ?? '',
      state: json['state'] ?? '',
      city: json['city'] ?? '',
      outlet: json['outlet'] ?? '',
      event: json['event'] ?? '',

      servingTime: json['serving_time'] ?? '',
      basicFacility: json['basic_facility'] ?? '',
      jobPosition: json['job_position'] ?? '',
      jobType: json['job_type'] ?? '',
      joiningType: json['joining_type'] ?? '',

      joiningDeadlineDate: _parseDate(json['joining_deadline_date']),

      noOfVacancy: json['no_of_vacancy'] ?? 0,
      price: json['price'] ?? '',
      salaryRange: json['salary_range'] ?? '',
      experienceRange: json['experience_range'] ?? '',

      allowedLeave: json['allowed_leave'] ?? '',
      menuDetails: json['menu_details'] ?? '',

      mealPreferences: List<String>.from(json['meal_preferences'] ?? []),
      foodPreferences: List<String>.from(json['food_preferences'] ?? []),
      cookingCategories: List<String>.from(json['cooking_categories'] ?? []),
      benefitList: List<String>.from(json['benefit_list'] ?? []),
      otherFacilities: List<String>.from(json['other_facilities'] ?? []),

      createdAt: _parseDate(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() => {
    'job_id': jobId,
    'job_type_id': jobTypeId,
    'job_category_id': jobCategoryId,
    'job_position_id': jobPositionId,
    'job_position_table_id': jobPositionTableId,
    'job_title': jobTitle,
    'overview': overview,
    'responsibilities': responsibilities,
    'requirements': requirements,
    'benefits': benefits,
    'job_category': jobCategory,
    'state': state,
    'city': city,
    'outlet': outlet,
    'event': event,
    'serving_time': servingTime,
    'basic_facility': basicFacility,
    'job_position': jobPosition,
    'job_type': jobType,
    'joining_type': joiningType,
    'joining_deadline_date': joiningDeadlineDate?.toIso8601String(),
    'no_of_vacancy': noOfVacancy,
    'price': price,
    'salary_range': salaryRange,
    'experience_range': experienceRange,
    'allowed_leave': allowedLeave,
    'menu_details': menuDetails,
    'meal_preferences': mealPreferences,
    'food_preferences': foodPreferences,
    'cooking_categories': cookingCategories,
    'benefit_list': benefitList,
    'other_facilities': otherFacilities,
    'created_at': createdAt?.toIso8601String(),
  };

  /// 🔥 created_at → "days ago"
  String get createdAtAgo {
    if (createdAt == null) return 'Not mentioned';

    final diff = DateTime.now().difference(createdAt!);

    if (diff.inDays == 0) return 'Today';
    if (diff.inDays == 1) return '1 day ago';
    return '${diff.inDays} days ago';
  }
}

/// Safe date parser
DateTime? _parseDate(dynamic value) {
  if (value == null || value.toString().isEmpty) return null;
  try {
    return DateTime.parse(value.toString());
  } catch (_) {
    return null;
  }
}
