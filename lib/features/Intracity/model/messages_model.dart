// To parse this JSON data, do
//
//     final messagesModel = messagesModelFromJson(jsonString);

import 'dart:convert';

List<MessagesModel> messagesModelFromJson(String str) =>
    List<MessagesModel>.from(
        json.decode(str).map((x) => MessagesModel.fromJson(x)));

String messagesModelToJson(List<MessagesModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class MessagesModel {
  List<Message>? messages;
  DateTime? datedOf;

  MessagesModel({
    this.messages,
    this.datedOf,
  });

  factory MessagesModel.fromJson(Map<String, dynamic> json) => MessagesModel(
        messages: json["messages"] == null
            ? []
            : List<Message>.from(
                json["messages"]!.map((x) => Message.fromJson(x))),
        datedOf:
            json["datedOf"] == null ? null : DateTime.parse(json["datedOf"]),
      );

  Map<String, dynamic> toJson() => {
        "messages": messages == null
            ? []
            : List<dynamic>.from(messages!.map((x) => x.toJson())),
        "datedOf": datedOf?.toIso8601String(),
      };
}

class Message {
  String? id;
  String? datedOf;
  String? chat;
  String? message;
  String? type;
  DateTime? sendedAt;
  dynamic recievedAt;
  dynamic seenAt;
  String? from;
  String? to;
  String? onEntityFrom;
  String? onEntityTo;
  int? v;

  Message({
    this.id,
    this.datedOf,
    this.chat,
    this.message,
    this.type,
    this.sendedAt,
    this.recievedAt,
    this.seenAt,
    this.from,
    this.to,
    this.onEntityFrom,
    this.onEntityTo,
    this.v,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        id: json["_id"],
        datedOf: json["dated_of"],
        chat: json["chat"],
        message: json["message"],
        type: json["type"],
        sendedAt: json["sended_at"] == null
            ? null
            : DateTime.parse(json["sended_at"]),
        recievedAt: json["recieved_at"],
        seenAt: json["seen_at"],
        from: json["from"],
        to: json["to"],
        onEntityFrom: json["onEntityFrom"],
        onEntityTo: json["onEntityTo"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "dated_of": datedOf,
        "chat": chat,
        "message": message,
        "type": type,
        "sended_at": sendedAt?.toIso8601String(),
        "recieved_at": recievedAt,
        "seen_at": seenAt,
        "from": from,
        "to": to,
        "onEntityFrom": onEntityFrom,
        "onEntityTo": onEntityTo,
        "__v": v,
      };
}
