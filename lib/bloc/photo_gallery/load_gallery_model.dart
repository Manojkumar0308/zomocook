// To parse this JSON data, do
//
//     final loadGalleryModel = loadGalleryModelFromJson(jsonString);

import 'dart:convert';

LoadGalleryModel loadGalleryModelFromJson(String str) => LoadGalleryModel.fromJson(json.decode(str));

String loadGalleryModelToJson(LoadGalleryModel data) => json.encode(data.toJson());

class LoadGalleryModel {
  bool? status;
  String? tab;
  Data? data;

  LoadGalleryModel({
    this.status,
    this.tab,
    this.data,
  });

  factory LoadGalleryModel.fromJson(Map<String, dynamic> json) => LoadGalleryModel(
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
  List<CandidateGallery>? candidateGallery;

  Data({
    this.candidateGallery,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    candidateGallery: json["candidate_gallery"] == null ? [] : List<CandidateGallery>.from(json["candidate_gallery"]!.map((x) => CandidateGallery.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "candidate_gallery": candidateGallery == null ? [] : List<dynamic>.from(candidateGallery!.map((x) => x.toJson())),
  };
}

class CandidateGallery {
  dynamic id;
  String? image;

  CandidateGallery({
    this.id,
    this.image,
  });

  factory CandidateGallery.fromJson(Map<String, dynamic> json) => CandidateGallery(
    id: json["id"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "image": image,
  };
}
