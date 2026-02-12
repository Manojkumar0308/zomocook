// To parse this JSON data, do
//
//     final loadSocialModel = loadSocialModelFromJson(jsonString);

import 'dart:convert';

LoadSocialModel loadSocialModelFromJson(String str) => LoadSocialModel.fromJson(json.decode(str));

String loadSocialModelToJson(LoadSocialModel data) => json.encode(data.toJson());

class LoadSocialModel {
  bool? status;
  String? tab;
  Data? data;

  LoadSocialModel({
    this.status,
    this.tab,
    this.data,
  });

  factory LoadSocialModel.fromJson(Map<String, dynamic> json) => LoadSocialModel(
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
  List<SocialMedia>? socialMedia;

  Data({
    this.socialMedia,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    socialMedia: json["social_media"] == null ? [] : List<SocialMedia>.from(json["social_media"]!.map((x) => SocialMedia.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "social_media": socialMedia == null ? [] : List<dynamic>.from(socialMedia!.map((x) => x.toJson())),
  };
}

class SocialMedia {
  String? url;
  String? platform;

  SocialMedia({
    this.url,
    this.platform,
  });

  factory SocialMedia.fromJson(Map<String, dynamic> json) => SocialMedia(
    url: json["url"],
    platform: json["platform"],
  );

  Map<String, dynamic> toJson() => {
    "url": url,
    "platform": platform,
  };
}
