// To parse this JSON data, do
//
//     final loadDocumentModel = loadDocumentModelFromJson(jsonString);

import 'dart:convert';

LoadDocumentModel loadDocumentModelFromJson(String str) =>
    LoadDocumentModel.fromJson(json.decode(str));

String loadDocumentModelToJson(LoadDocumentModel data) =>
    json.encode(data.toJson());

class LoadDocumentModel {
  bool? status;
  String? tab;
  Data? data;

  LoadDocumentModel({this.status, this.tab, this.data});

  factory LoadDocumentModel.fromJson(Map<String, dynamic> json) =>
      LoadDocumentModel(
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
  String? idProofType;
  String? idProof;
  String? addressProof;
  String? academicCertificate;
  String? experienceCertificate;
  String? policeVerification;
  String? resume;

  Data({
    this.idProofType,
    this.idProof,
    this.addressProof,
    this.academicCertificate,
    this.experienceCertificate,
    this.policeVerification,
    this.resume,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    idProofType: json["id_proof_type"],
    idProof: json["id_proof"],
    addressProof: json["address_proof"],
    academicCertificate: json["academic_certificate"],
    experienceCertificate: json["experience_certificate"],
    policeVerification: json["police_verification"],
    resume: json["resume"],
  );

  Map<String, dynamic> toJson() => {
    "id_proof_type": idProofType,
    "id_proof": idProof,
    "address_proof": addressProof,
    "academic_certificate": academicCertificate,
    "experience_certificate": experienceCertificate,
    "police_verification": policeVerification,
    "resume": resume,
  };
}
