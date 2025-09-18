// To parse this JSON data, do
//
//     final rentalConversationModel = rentalConversationModelFromJson(jsonString);

import 'dart:convert';

RentalConversationModel rentalConversationModelFromJson(String str) =>
    RentalConversationModel.fromJson(json.decode(str));

String rentalConversationModelToJson(RentalConversationModel data) =>
    json.encode(data.toJson());

class RentalConversationModel {
  Messages? messages;

  RentalConversationModel({
    this.messages,
  });

  factory RentalConversationModel.fromJson(Map<String, dynamic> json) =>
      RentalConversationModel(
        messages: json["messages"] == null
            ? null
            : Messages.fromJson(json["messages"]),
      );

  Map<String, dynamic> toJson() => {
        "messages": messages?.toJson(),
      };
}

class Messages {
  List<Result>? results;
  int? page;
  int? limit;
  int? totalPages;
  int? totalResults;
  bool? isNextPage;
  bool? isPreviousPage;

  Messages({
    this.results,
    this.page,
    this.limit,
    this.totalPages,
    this.totalResults,
    this.isNextPage,
    this.isPreviousPage,
  });

  factory Messages.fromJson(Map<String, dynamic> json) => Messages(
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
  String? conversationId;
  String? text;
  String? sender;
  String? receiver;
  DateTime? sendAt;
  dynamic deletedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? seenAt;
  String? id;
  Attachment? attachment;

  Result({
    this.conversationId,
    this.text,
    this.sender,
    this.receiver,
    this.sendAt,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.seenAt,
    this.id,
    this.attachment,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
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
        seenAt:
            json["seen_at"] == null ? null : DateTime.parse(json["seen_at"]),
        id: json["id"],
        attachment: json["attachment"] == null
            ? null
            : Attachment.fromJson(json["attachment"]),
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
        "seen_at": seenAt?.toIso8601String(),
        "id": id,
        "attachment": attachment?.toJson(),
      };
}

class Attachment {
  String? attachment;
  String? sender;
  String? attachmentType;
  bool? isDeleted;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? conversationId;
  String? id;

  Attachment({
    this.attachment,
    this.sender,
    this.attachmentType,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.conversationId,
    this.id,
  });

  factory Attachment.fromJson(Map<String, dynamic> json) => Attachment(
        attachment: json["attachment"],
        sender: json["sender"],
        attachmentType: json["attachment_type"],
        isDeleted: json["is_deleted"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        conversationId: json["conversation_id"],
        id: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "attachment": attachment,
        "sender": sender,
        "attachment_type": attachmentType,
        "is_deleted": isDeleted,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "conversation_id": conversationId,
        "id": id,
      };
}
