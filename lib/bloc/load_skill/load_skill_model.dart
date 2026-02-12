// To parse this JSON data, do
//
//     final loadSkillModel = loadSkillModelFromJson(jsonString);

import 'dart:convert';

LoadSkillModel loadSkillModelFromJson(String str) => LoadSkillModel.fromJson(json.decode(str));

String loadSkillModelToJson(LoadSkillModel data) => json.encode(data.toJson());

class LoadSkillModel {
  bool? status;
  String? tab;
  Data? data;

  LoadSkillModel({
    this.status,
    this.tab,
    this.data,
  });

  factory LoadSkillModel.fromJson(Map<String, dynamic> json) => LoadSkillModel(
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
  List<CookingPreferenceListElement>? skillCategoryList;
  List<CookingPreferenceListElement>? cookingPreferenceList;

  Data({
    this.candidate,
    this.skillCategoryList,
    this.cookingPreferenceList,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    candidate: json["candidate"] == null ? null : Candidate.fromJson(json["candidate"]),
    skillCategoryList: json["skill_category_list"] == null ? [] : List<CookingPreferenceListElement>.from(json["skill_category_list"]!.map((x) => CookingPreferenceListElement.fromJson(x))),
    cookingPreferenceList: json["cooking_preference_list"] == null ? [] : List<CookingPreferenceListElement>.from(json["cooking_preference_list"]!.map((x) => CookingPreferenceListElement.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "candidate": candidate?.toJson(),
    "skill_category_list": skillCategoryList == null ? [] : List<dynamic>.from(skillCategoryList!.map((x) => x.toJson())),
    "cooking_preference_list": cookingPreferenceList == null ? [] : List<dynamic>.from(cookingPreferenceList!.map((x) => x.toJson())),
  };
}

class Candidate {
  List<CookingPreference>? cookingPreference;
  List<SkillCategory>? skillCategories;
  List<Skill>? skills;

  Candidate({
    this.cookingPreference,
    this.skillCategories,
    this.skills,
  });

  factory Candidate.fromJson(Map<String, dynamic> json) => Candidate(
    cookingPreference: json["cooking_preference"] == null ? [] : List<CookingPreference>.from(json["cooking_preference"]!.map((x) => CookingPreference.fromJson(x))),
    skillCategories: json["skill_categories"] == null ? [] : List<SkillCategory>.from(json["skill_categories"]!.map((x) => SkillCategory.fromJson(x))),
    skills: json["skills"] == null ? [] : List<Skill>.from(json["skills"]!.map((x) => Skill.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "cooking_preference": cookingPreference == null ? [] : List<dynamic>.from(cookingPreference!.map((x) => x.toJson())),
    "skill_categories": skillCategories == null ? [] : List<dynamic>.from(skillCategories!.map((x) => x.toJson())),
    "skills": skills == null ? [] : List<dynamic>.from(skills!.map((x) => x.toJson())),
  };
}

class CookingPreference {
  int? id;
  String? menuName;

  CookingPreference({
    this.id,
    this.menuName,
  });

  factory CookingPreference.fromJson(Map<String, dynamic> json) => CookingPreference(
    id: json["id"],
    menuName: json["menu_name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "menu_name": menuName,
  };
}

class SkillCategory {
  int? id;
  String? name;

  SkillCategory({
    this.id,
    this.name,
  });

  factory SkillCategory.fromJson(Map<String, dynamic> json) => SkillCategory(
    id: json["id"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
  };
}

class Skill {
  int? id;
  String? name;
  int? categoryId;

  Skill({
    this.id,
    this.name,
    this.categoryId,
  });

  factory Skill.fromJson(Map<String, dynamic> json) => Skill(
    id: json["id"],
    name: json["name"],
    categoryId: json["category_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "category_id": categoryId,
  };
}

class CookingPreferenceListElement {
  int? id;
  String? name;
  int? positionId;

  CookingPreferenceListElement({
    this.id,
    this.name,
    this.positionId,
  });

  factory CookingPreferenceListElement.fromJson(Map<String, dynamic> json) => CookingPreferenceListElement(
    id: json["id"],
    name: json["name"],
    positionId: json["position_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "position_id": positionId,
  };
}
