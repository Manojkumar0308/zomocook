// To parse this JSON data, do
//
//     final webSettingModel = webSettingModelFromJson(jsonString);

import 'dart:convert';

WebSettingModel webSettingModelFromJson(String str) => WebSettingModel.fromJson(json.decode(str));

String webSettingModelToJson(WebSettingModel data) => json.encode(data.toJson());

class WebSettingModel {
  bool status;
  String message;
  Data data;

  WebSettingModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory WebSettingModel.fromJson(Map<String, dynamic> json) => WebSettingModel(
    status: json["status"],
    message: json["message"],
    data: Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data.toJson(),
  };
}

class Data {
  String companyName;
  String emailId;
  String phoneNo;
  String whatsappNo;
  String facebookLink;
  String instagramLink;
  String twitterLink;
  String linkedinLink;
  String youtubeLink;
  String copyright;
  String logo;
  String address;

  Data({
    required this.companyName,
    required this.emailId,
    required this.phoneNo,
    required this.whatsappNo,
    required this.facebookLink,
    required this.instagramLink,
    required this.twitterLink,
    required this.linkedinLink,
    required this.youtubeLink,
    required this.copyright,
    required this.logo,
    required this.address,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    companyName: json["company_name"],
    emailId: json["email_id"],
    phoneNo: json["phone_no"],
    whatsappNo: json["whatsapp_no"],
    facebookLink: json["facebook_link"],
    instagramLink: json["instagram_link"],
    twitterLink: json["twitter_link"],
    linkedinLink: json["linkedin_link"],
    youtubeLink: json["youtube_link"],
    copyright: json["copyright"],
    logo: json["logo"],
    address: json["address"],
  );

  Map<String, dynamic> toJson() => {
    "company_name": companyName,
    "email_id": emailId,
    "phone_no": phoneNo,
    "whatsapp_no": whatsappNo,
    "facebook_link": facebookLink,
    "instagram_link": instagramLink,
    "twitter_link": twitterLink,
    "linkedin_link": linkedinLink,
    "youtube_link": youtubeLink,
    "copyright": copyright,
    "logo": logo,
    "address": address,
  };
}
