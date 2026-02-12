// To parse this JSON data, do
//
//     final notificationList = notificationListFromJson(jsonString);

import 'dart:convert';

NotificationList notificationListFromJson(String str) =>
    NotificationList.fromJson(json.decode(str));

String notificationListToJson(NotificationList data) =>
    json.encode(data.toJson());

class NotificationList {
  bool status;
  String message;
  List<Notifications> data;

  NotificationList({
    required this.status,
    required this.message,
    required this.data,
  });

  factory NotificationList.fromJson(Map<String, dynamic> json) =>
      NotificationList(
        status: json["status"],
        message: json["message"],
        data: List<Notifications>.from(
          json["data"].map((x) => Notifications.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Notifications {
  final String? title;
  final String? shortDetail;
  final String? image;
  final String? createdAt;

  Notifications({
    this.title,
    this.shortDetail,
    this.image,
    this.createdAt,
  });

  factory Notifications.fromJson(Map<String, dynamic> json) {
    return Notifications(
      title: json["title"] as String?,
      shortDetail: json["short_detail"] as String?,
      image: json["image"] as String?,
      createdAt: json["created_at"] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    "title": title,
    "short_detail": shortDetail,
    "image": image,
    "created_at": createdAt,
  };
}

