// To parse this JSON data, do
//
//     final commonResponseModel = commonResponseModelFromJson(jsonString);

import 'dart:convert';

CommonResponseModel commonResponseModelFromJson(String str) => CommonResponseModel.fromJson(json.decode(str));

String commonResponseModelToJson(CommonResponseModel data) => json.encode(data.toJson());

class CommonResponseModel {
  bool? status;
  String? message;

  CommonResponseModel({
    this.status,
    this.message,
  });

  factory CommonResponseModel.fromJson(dynamic json) => CommonResponseModel(
    status: json["status"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
  };
}


class CommonResponsePhotoModel {
  bool? success;
  String? message;

  CommonResponsePhotoModel({
    this.success,
    this.message,
  });

  factory CommonResponsePhotoModel.fromJson(dynamic json) => CommonResponsePhotoModel(
    success: json["success"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": success,
    "message": message,
  };
}
