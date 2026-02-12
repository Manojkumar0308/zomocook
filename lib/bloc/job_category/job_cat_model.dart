// To parse this JSON data, use:
// final jobCategoryResponse = JobCategoryResponse.fromJson(jsonString);

class JobCategoryResponse {
  bool? status;
  String? message;
  List<JobCategoryData>? data;

  JobCategoryResponse({this.status, this.message, this.data});

  factory JobCategoryResponse.fromJson(Map<String, dynamic> json) {
    return JobCategoryResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? List<JobCategoryData>.from(
          json['data'].map((x) => JobCategoryData.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'message': message,
    'data': data?.map((x) => x.toJson()).toList(),
  };
}

class JobCategoryData {
  int? id;
  String? name;

  JobCategoryData({this.id, this.name});

  factory JobCategoryData.fromJson(Map<String, dynamic> json) {
    return JobCategoryData(
      id: json['id'] as int?,
      name: json['name'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
  };
}
