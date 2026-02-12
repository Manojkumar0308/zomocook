// To parse this JSON data, do
//
//     final sliderListModel = sliderListModelFromJson(jsonString);

import 'dart:convert';

SliderListModel sliderListModelFromJson(String str) => SliderListModel.fromJson(json.decode(str));

String sliderListModelToJson(SliderListModel data) => json.encode(data.toJson());

class SliderListModel {
  bool? status;
  String? message;
  List<SliderData>? data;

  SliderListModel({
    this.status,
    this.message,
    this.data,
  });

  factory SliderListModel.fromJson(Map<String, dynamic> json) => SliderListModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<SliderData>.from(json["data"]!.map((x) => SliderData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class SliderData {
  String? title;
  String? image;

  SliderData({
    this.title,
    this.image,
  });

  factory SliderData.fromJson(Map<String, dynamic> json) => SliderData(
    title: json["title"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "image": image,
  };
}
