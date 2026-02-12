import 'dart:convert';

SkillsPrefModel skillsPrefModelFromJson(String str) =>
    SkillsPrefModel.fromJson(json.decode(str));

class SkillsPrefModel {
  final bool? status;
  final String? tab;
  final SkillsData? data;

  SkillsPrefModel({this.status, this.tab, this.data});

  factory SkillsPrefModel.fromJson(Map<String, dynamic> json) {
    return SkillsPrefModel(
      status: json["status"],
      tab: json["tab"],
      data: json["data"] != null ? SkillsData.fromJson(json["data"]) : null,
    );
  }
}

class SkillsData {
  final SkillsCandidate? candidate;
  final List<SkillCategoryList>? skillCategoryList;
  final List<CookingPreferenceList>? cookingPreferenceList;

  SkillsData({
    this.candidate,
    this.skillCategoryList,
    this.cookingPreferenceList,
  });

  factory SkillsData.fromJson(Map<String, dynamic> json) {
    return SkillsData(
      candidate: json["candidate"] != null
          ? SkillsCandidate.fromJson(json["candidate"])
          : null,
      skillCategoryList:
          (json["skill_category_list"] as List?)
              ?.map((e) => SkillCategoryList.fromJson(e))
              .toList() ??
          [],
      cookingPreferenceList:
          (json["cooking_preference_list"] as List?)
              ?.map((e) => CookingPreferenceList.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class SkillsCandidate {
  final List<SimpleItem>? cookingPreference;
  final List<SimpleItem>? skillCategories;
  final List<SimpleItem>? skills;

  SkillsCandidate({this.cookingPreference, this.skillCategories, this.skills});

  factory SkillsCandidate.fromJson(Map<String, dynamic> json) {
    return SkillsCandidate(
      cookingPreference:
          (json["cooking_preference"] as List?)
              ?.map((e) => SimpleItem.fromJson(e))
              .toList() ??
          [],
      skillCategories:
          (json["skill_categories"] as List?)
              ?.map((e) => SimpleItem.fromJson(e))
              .toList() ??
          [],
      skills:
          (json["skills"] as List?)
              ?.map((e) => SimpleItem.fromJson(e))
              .toList() ??
          [],
    );
  }
}

/// 🔹 Common simple id-name model (reuse everywhere)
class SimpleItem {
  final int? id;
  final String? name;

  SimpleItem({this.id, this.name});

  factory SimpleItem.fromJson(Map<String, dynamic> json) {
    return SimpleItem(id: json["id"], name: json["name"]);
  }
}

/// 🔹 skill_category_list model
class SkillCategoryList {
  final int? id;
  final String? name;
  final int? positionId;

  SkillCategoryList({this.id, this.name, this.positionId});

  factory SkillCategoryList.fromJson(Map<String, dynamic> json) {
    return SkillCategoryList(
      id: json["id"],
      name: json["name"],
      positionId: json["position_id"],
    );
  }
}

/// 🔹 cooking_preference_list model
class CookingPreferenceList {
  final int? id;
  final String? name;
  final int? positionId;

  CookingPreferenceList({this.id, this.name, this.positionId});

  factory CookingPreferenceList.fromJson(Map<String, dynamic> json) {
    return CookingPreferenceList(
      id: json["id"],
      name: json["name"],
      positionId: json["position_id"],
    );
  }
}
