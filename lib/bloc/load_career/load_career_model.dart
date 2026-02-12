// To parse this JSON data, do
//
//     final loadCareerModel = loadCareerModelFromJson(jsonString);

import 'dart:convert';

LoadCareerModel loadCareerModelFromJson(String str) =>
    LoadCareerModel.fromJson(json.decode(str));

String loadCareerModelToJson(LoadCareerModel data) =>
    json.encode(data.toJson());

class LoadCareerModel {
  bool? status;
  String? tab;
  Data? data;

  LoadCareerModel({this.status, this.tab, this.data});

  factory LoadCareerModel.fromJson(Map<String, dynamic> json) =>
      LoadCareerModel(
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
  String? aboutMe;
  List<CareerHighlight>? careerHighlights;
  List<CareerHighlight>? whyChooseMe;

  Data({this.aboutMe, this.careerHighlights, this.whyChooseMe});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    aboutMe: json["about_me"],
    careerHighlights: json["career_highlights"] == null
        ? []
        : List<CareerHighlight>.from(
            json["career_highlights"]!.map((x) => CareerHighlight.fromJson(x)),
          ),
    whyChooseMe: json["why_choose_me"] == null
        ? []
        : List<CareerHighlight>.from(
            json["why_choose_me"]!.map((x) => CareerHighlight.fromJson(x)),
          ),
  );

  Map<String, dynamic> toJson() => {
    "about_me": aboutMe,
    "career_highlights": careerHighlights == null
        ? []
        : List<dynamic>.from(careerHighlights!.map((x) => x.toJson())),
    "why_choose_me": whyChooseMe == null
        ? []
        : List<dynamic>.from(whyChooseMe!.map((x) => x.toJson())),
  };
}

class CareerHighlight {
  Type? type;
  String? title;

  CareerHighlight({this.type, this.title});

  factory CareerHighlight.fromJson(Map<String, dynamic> json) =>
      CareerHighlight(
        type: typeValues.map[json["type"]]!,
        title: json["title"],
      );

  Map<String, dynamic> toJson() => {
    "type": typeValues.reverse[type],
    "title": title,
  };
}

enum Type { CAREER_HIGHLIGHT, WHY_CHOOSE_ME }

final typeValues = EnumValues({
  "Career Highlight": Type.CAREER_HIGHLIGHT,
  "Why Choose Me": Type.WHY_CHOOSE_ME,
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
