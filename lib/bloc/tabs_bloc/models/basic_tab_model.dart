// To parse this JSON data, do
//
//     final basicTabModel = basicTabModelFromJson(jsonString);

import 'dart:convert';

BasicTabModel basicTabModelFromJson(String str) => BasicTabModel.fromJson(json.decode(str));

String basicTabModelToJson(BasicTabModel data) => json.encode(data.toJson());

class BasicTabModel {
  bool? status;
  String? tab;
  Data? data;

  BasicTabModel({
    this.status,
    this.tab,
    this.data,
  });

  factory BasicTabModel.fromJson(Map<String, dynamic> json) => BasicTabModel(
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
  List<LanguageList>? languageList;

  Data({
    this.candidate,
    this.languageList,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    candidate: json["candidate"] == null ? null : Candidate.fromJson(json["candidate"]),
    languageList: json["language_list"] == null ? [] : List<LanguageList>.from(json["language_list"]!.map((x) => LanguageList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "candidate": candidate?.toJson(),
    "language_list": languageList == null ? [] : List<dynamic>.from(languageList!.map((x) => x.toJson())),
  };
}

class Candidate {
  dynamic name;
  dynamic emailId;
  String? phoneNo;
  dynamic altPhoneNo;
  dynamic dob;
  dynamic age;
  dynamic gender;
  dynamic maritalStatus;
  dynamic stateId;
  dynamic stateName;
  dynamic cityId;
  dynamic cityName;
  dynamic address;
  List<dynamic>? languages;
  dynamic profileImage;

  Candidate({
    this.name,
    this.emailId,
    this.phoneNo,
    this.altPhoneNo,
    this.dob,
    this.age,
    this.gender,
    this.maritalStatus,
    this.stateId,
    this.stateName,
    this.cityId,
    this.cityName,
    this.address,
    this.languages,
    this.profileImage,
  });

  factory Candidate.fromJson(Map<String, dynamic> json) => Candidate(
    name: json["name"],
    emailId: json["email_id"],
    phoneNo: json["phone_no"],
    altPhoneNo: json["alt_phone_no"],
    dob: json["dob"],
    age: json["age"],
    gender: json["gender"],
    maritalStatus: json["marital_status"],
    stateId: json["state_id"],
    stateName: json["state_name"],
    cityId: json["city_id"],
    cityName: json["city_name"],
    address: json["address"],
    languages: json["languages"] == null ? [] : List<dynamic>.from(json["languages"]!.map((x) => x)),
    profileImage: json["profile_image"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "email_id": emailId,
    "phone_no": phoneNo,
    "alt_phone_no": altPhoneNo,
    "dob": dob,
    "age": age,
    "gender": gender,
    "marital_status": maritalStatus,
    "state_id": stateId,
    "state_name": stateName,
    "city_id": cityId,
    "city_name": cityName,
    "address": address,
    "languages": languages == null ? [] : List<dynamic>.from(languages!.map((x) => x)),
    "profile_image": profileImage,
  };
}

class LanguageList {
  int? id;
  String? name;

  LanguageList({
    this.id,
    this.name,
  });

  factory LanguageList.fromJson(Map<String, dynamic> json) => LanguageList(
    id: json["id"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
  };
}
