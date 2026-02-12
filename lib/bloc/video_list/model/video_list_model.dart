// To parse this JSON data, do
//
//     final videoListModel = videoListModelFromJson(jsonString);

import 'dart:convert';

VideoListModel videoListModelFromJson(String str) => VideoListModel.fromJson(json.decode(str));

String videoListModelToJson(VideoListModel data) => json.encode(data.toJson());

class VideoListModel {
  bool? status;
  String? message;
  List<VideoData>? data;

  VideoListModel({
    this.status,
    this.message,
    this.data,
  });

  factory VideoListModel.fromJson(Map<String, dynamic> json) => VideoListModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<VideoData>.from(json["data"]!.map((x) => VideoData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class VideoData {
  String? title;
  String? videoUrl;

  VideoData({
    this.title,
    this.videoUrl,
  });

  factory VideoData.fromJson(Map<String, dynamic> json) => VideoData(
    title: json["title"],
    videoUrl: json["video_url"],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "video_url": videoUrl,
  };
}
