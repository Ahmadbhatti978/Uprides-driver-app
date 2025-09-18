// To parse this JSON data, do
//
//     final allConversationsModel = allConversationsModelFromJson(jsonString);

import 'dart:convert';

AllConversationsModel allConversationsModelFromJson(String str) =>
    AllConversationsModel.fromJson(json.decode(str));

String allConversationsModelToJson(AllConversationsModel data) =>
    json.encode(data.toJson());

class AllConversationsModel {
  Conversations? conversations;

  AllConversationsModel({
    this.conversations,
  });

  factory AllConversationsModel.fromJson(Map<String, dynamic> json) =>
      AllConversationsModel(
        conversations: json["conversations"] == null
            ? null
            : Conversations.fromJson(json["conversations"]),
      );

  Map<String, dynamic> toJson() => {
        "conversations": conversations?.toJson(),
      };
}

class Conversations {
  List<Result>? results;
  int? page;
  int? limit;
  int? totalPages;
  int? totalResults;
  bool? isNextPage;
  bool? isPreviousPage;

  Conversations({
    this.results,
    this.page,
    this.limit,
    this.totalPages,
    this.totalResults,
    this.isNextPage,
    this.isPreviousPage,
  });

  factory Conversations.fromJson(Map<String, dynamic> json) => Conversations(
        results: json["results"] == null
            ? []
            : List<Result>.from(
                json["results"]!.map((x) => Result.fromJson(x))),
        page: json["page"],
        limit: json["limit"],
        totalPages: json["totalPages"],
        totalResults: json["totalResults"],
        isNextPage: json["isNextPage"],
        isPreviousPage: json["isPreviousPage"],
      );

  Map<String, dynamic> toJson() => {
        "results": results == null
            ? []
            : List<dynamic>.from(results!.map((x) => x.toJson())),
        "page": page,
        "limit": limit,
        "totalPages": totalPages,
        "totalResults": totalResults,
        "isNextPage": isNextPage,
        "isPreviousPage": isPreviousPage,
      };
}

class Result {
  String? id;
  String? groupTitle;
  List<String>? members;
  String? vehicleId;
  bool? isDeleted;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  LastMessage? lastMessage;
  Map<String, int>? unreadCount;
  String? resultId;
  User? user;

  Result({
    this.id,
    this.groupTitle,
    this.members,
    this.vehicleId,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.lastMessage,
    this.unreadCount,
    this.resultId,
    this.user,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        id: json["_id"],
        groupTitle: json["groupTitle"],
        members: json["members"] == null
            ? []
            : List<String>.from(json["members"]!.map((x) => x)),
        vehicleId: json["vehicle_id"],
        isDeleted: json["is_deleted"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        lastMessage: json["last_message"] == null
            ? null
            : LastMessage.fromJson(json["last_message"]),
        unreadCount: Map.from(json["unread_count"]!)
            .map((k, v) => MapEntry<String, int>(k, v)),
        resultId: json["id"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "groupTitle": groupTitle,
        "members":
            members == null ? [] : List<dynamic>.from(members!.map((x) => x)),
        "vehicle_id": vehicleId,
        "is_deleted": isDeleted,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "last_message": lastMessage?.toJson(),
        "unread_count": Map.from(unreadCount!)
            .map((k, v) => MapEntry<String, dynamic>(k, v)),
        "id": resultId,
        "user": user?.toJson(),
      };
}

class LastMessage {
  String? conversationId;
  String? text;
  String? sender;
  String? receiver;
  DateTime? sendAt;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? id;
  String? attachment;

  LastMessage({
    this.conversationId,
    this.text,
    this.sender,
    this.receiver,
    this.sendAt,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.id,
    this.attachment,
  });

  factory LastMessage.fromJson(Map<String, dynamic> json) => LastMessage(
        conversationId: json["conversation_id"],
        text: json["text"],
        sender: json["sender"],
        receiver: json["receiver"],
        sendAt:
            json["send_at"] == null ? null : DateTime.parse(json["send_at"]),
        deletedAt: json["deleted_at"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        id: json["id"],
        attachment: json["attachment"],
      );

  Map<String, dynamic> toJson() => {
        "conversation_id": conversationId,
        "text": text,
        "sender": sender,
        "receiver": receiver,
        "send_at": sendAt?.toIso8601String(),
        "deleted_at": deletedAt,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "id": id,
        "attachment": attachment,
      };
}

class User {
  String? organizationId;
  String? fullName;
  String? profilePic;
  bool? isActive;
  String? status;

  User({
    this.organizationId,
    this.fullName,
    this.profilePic,
    this.isActive,
    this.status,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        organizationId: json["organization_id"],
        fullName: json["full_name"],
        profilePic: json["profile_pic"],
        isActive: json["is_active"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "organization_id": organizationId,
        "full_name": fullName,
        "profile_pic": profilePic,
        "is_active": isActive,
        "status": status,
      };
}
