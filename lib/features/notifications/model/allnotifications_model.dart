// To parse this JSON data, do
//
//     final notificationModel = notificationModelFromJson(jsonString);

import 'dart:convert';

NotificationModel notificationModelFromJson(String str) =>
    NotificationModel.fromJson(json.decode(str));

String notificationModelToJson(NotificationModel data) =>
    json.encode(data.toJson());

class NotificationModel {
  String? message;
  List<Datum>? data;
  int? total;
  int? page;
  int? totalPages;
  bool? hasNextPage;
  bool? hasPrevPage;

  NotificationModel({
    this.message,
    this.data,
    this.total,
    this.page,
    this.totalPages,
    this.hasNextPage,
    this.hasPrevPage,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      NotificationModel(
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
        total: json["total"],
        page: json["page"],
        totalPages: json["totalPages"],
        hasNextPage: json["hasNextPage"],
        hasPrevPage: json["hasPrevPage"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "total": total,
        "page": page,
        "totalPages": totalPages,
        "hasNextPage": hasNextPage,
        "hasPrevPage": hasPrevPage,
      };
}

class Datum {
  String? id;
  String? notificationType;
  String? notificationContentType;
  String? userId;
  String? jobId;
  String? priority;
  String? status;
  String? title;
  String? content;
  String? body;
  dynamic readAt;
  DateTime? sentAt;
  dynamic deliveredAt;
  bool? isDeleted;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? datumId;

  Datum({
    this.id,
    this.notificationType,
    this.notificationContentType,
    this.userId,
    this.jobId,
    this.priority,
    this.status,
    this.title,
    this.content,
    this.body,
    this.readAt,
    this.sentAt,
    this.deliveredAt,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.datumId,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["_id"],
        notificationType: json["notification_type"],
        notificationContentType: json["notification_content_type"],
        userId: json["user_id"],
        jobId: json["job_id"],
        priority: json["priority"],
        status: json["status"],
        title: json["title"],
        content: json["content"],
        body: json["body"],
        readAt: json["read_at"],
        sentAt:
            json["sent_at"] == null ? null : DateTime.parse(json["sent_at"]),
        deliveredAt: json["delivered_at"],
        isDeleted: json["is_deleted"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        datumId: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "notification_type": notificationTypeValues.reverse[notificationType],
        "notification_content_type":
            notificationContentTypeValues.reverse[notificationContentType],
        "user_id": userIdValues.reverse[userId],
        "job_id": jobId,
        "priority": priorityValues.reverse[priority],
        "status": statusValues.reverse[status],
        "title": titleValues.reverse[title],
        "content": content,
        "body": body,
        "read_at": readAt,
        "sent_at": sentAt?.toIso8601String(),
        "delivered_at": deliveredAt,
        "is_deleted": isDeleted,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "id": datumId,
      };
}

enum NotificationContentType { SIMPLE_NOTIIFCATION }

final notificationContentTypeValues = EnumValues(
    {"SIMPLE_NOTIIFCATION": NotificationContentType.SIMPLE_NOTIIFCATION});

enum NotificationType { MOBILE_PUSH }

final notificationTypeValues =
    EnumValues({"MOBILE_PUSH": NotificationType.MOBILE_PUSH});

enum Priority { HIGH }

final priorityValues = EnumValues({"HIGH": Priority.HIGH});

enum Status { PENDING }

final statusValues = EnumValues({"PENDING": Status.PENDING});

enum Title { YOU_GOT_A_NEW_MESSAGE }

final titleValues =
    EnumValues({"You got a new message": Title.YOU_GOT_A_NEW_MESSAGE});

enum UserId { THE_67_BF3_D7994778_D37_A9922238 }

final userIdValues = EnumValues(
    {"67bf3d7994778d37a9922238": UserId.THE_67_BF3_D7994778_D37_A9922238});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
