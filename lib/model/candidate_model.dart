class CandidateModel {
  final int id;
  final String name;
  dynamic jobCategory;
  dynamic jobPosition;
  dynamic jobType;
  final String phoneNo;
  final String email;
  final String profileImage;
  final String dob;
  final String gender;
  final int stateId;
  final String stateName;
  final int cityId;
  final String cityName;
  final String address;
  final String kycStatus;
  final String profileStatus;

  CandidateModel({
    required this.id,
    required this.name,
    this.jobCategory,this.jobPosition,
    this.jobType,
    required this.phoneNo,
    required this.email,
    required this.profileImage,
    required this.dob,
    required this.gender,
    required this.stateId,
    required this.stateName,
    required this.cityId,
    required this.cityName,
    required this.address,
    required this.kycStatus,
    required this.profileStatus,
  });

  factory CandidateModel.fromJson(Map<String, dynamic> json) {
    int parseInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    return CandidateModel(
      id: parseInt(json['id']),
      name: json['name'] ?? '',
      jobCategory: json['job_category'],
      jobPosition: json["job_positions"],
      jobType: json['job_type'],
      phoneNo: json['phone_no'] ?? '',
      email: json['email_id'] ?? '',
      profileImage: json['profile_image'] ?? '',
      dob: json['dob'] ?? '',
      gender: json['gender'] ?? '',
      stateId: parseInt(json['state_id']),
      stateName: json['state_name'] ?? '',
      cityId: parseInt(json['city_id']),
      cityName: json['city_name'] ?? '',
      address: json['address'] ?? '',
      kycStatus: json['kyc_status'] ?? '',
      profileStatus: json['profile_status'] ?? '',
    );
  }
}