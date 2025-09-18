// To parse this JSON data, do
//
//     final initiateChatModel = initiateChatModelFromJson(jsonString);

import 'dart:convert';

InitiateChatModel initiateChatModelFromJson(String str) =>
    InitiateChatModel.fromJson(json.decode(str));

String initiateChatModelToJson(InitiateChatModel data) =>
    json.encode(data.toJson());

class InitiateChatModel {
  String? message;
  Chat? chat;

  InitiateChatModel({
    this.message,
    this.chat,
  });

  factory InitiateChatModel.fromJson(Map<String, dynamic> json) =>
      InitiateChatModel(
        message: json["message"],
        chat: json["chat"] == null ? null : Chat.fromJson(json["chat"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "chat": chat?.toJson(),
      };
}

class Chat {
  String? id;
  User? user;
  Driver? driver;
  int? v;
  DateTime? createdAt;
  DateTime? updatedAt;

  Chat({
    this.id,
    this.user,
    this.driver,
    this.v,
    this.createdAt,
    this.updatedAt,
  });

  factory Chat.fromJson(Map<String, dynamic> json) => Chat(
        id: json["_id"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        driver: json["driver"] == null ? null : Driver.fromJson(json["driver"]),
        v: json["__v"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "user": user?.toJson(),
        "driver": driver?.toJson(),
        "__v": v,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}

class Driver {
  Documents? documents;
  String? id;
  String? phoneNumber;
  bool? phoneVerified;
  String? email;
  bool? emailVerified;
  String? fullName;
  String? profilePhoto;
  String? vehicleId;
  List<dynamic>? currentRides;
  CurrentLocation? currentLocation;
  int? radius;
  List<dynamic>? completedRides;
  String? fcmToken;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? organizationId;

  Driver({
    this.documents,
    this.id,
    this.phoneNumber,
    this.phoneVerified,
    this.email,
    this.emailVerified,
    this.fullName,
    this.profilePhoto,
    this.vehicleId,
    this.currentRides,
    this.currentLocation,
    this.radius,
    this.completedRides,
    this.fcmToken,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.organizationId,
  });

  factory Driver.fromJson(Map<String, dynamic> json) => Driver(
        documents: json["documents"] == null
            ? null
            : Documents.fromJson(json["documents"]),
        id: json["_id"],
        phoneNumber: json["phone_number"],
        phoneVerified: json["phone_verified"],
        email: json["email"],
        emailVerified: json["email_verified"],
        fullName: json["full_name"],
        profilePhoto: json["profile_photo"],
        vehicleId: json["vehicle_id"],
        currentRides: json["current_rides"] == null
            ? []
            : List<dynamic>.from(json["current_rides"]!.map((x) => x)),
        currentLocation: json["current_location"] == null
            ? null
            : CurrentLocation.fromJson(json["current_location"]),
        radius: json["radius"],
        completedRides: json["completed_rides"] == null
            ? []
            : List<dynamic>.from(json["completed_rides"]!.map((x) => x)),
        fcmToken: json["fcm_token"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        organizationId: json["organization_id"],
      );

  Map<String, dynamic> toJson() => {
        "documents": documents?.toJson(),
        "_id": id,
        "phone_number": phoneNumber,
        "phone_verified": phoneVerified,
        "email": email,
        "email_verified": emailVerified,
        "full_name": fullName,
        "profile_photo": profilePhoto,
        "vehicle_id": vehicleId,
        "current_rides": currentRides == null
            ? []
            : List<dynamic>.from(currentRides!.map((x) => x)),
        "current_location": currentLocation?.toJson(),
        "radius": radius,
        "completed_rides": completedRides == null
            ? []
            : List<dynamic>.from(completedRides!.map((x) => x)),
        "fcm_token": fcmToken,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "organization_id": organizationId,
      };
}

class CurrentLocation {
  String? type;
  List<int>? coordinates;
  String? id;

  CurrentLocation({
    this.type,
    this.coordinates,
    this.id,
  });

  factory CurrentLocation.fromJson(Map<String, dynamic> json) =>
      CurrentLocation(
        type: json["type"],
        coordinates: json["coordinates"] == null
            ? []
            : List<int>.from(json["coordinates"]!.map((x) => x)),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "coordinates": coordinates == null
            ? []
            : List<dynamic>.from(coordinates!.map((x) => x)),
        "_id": id,
      };
}

class Documents {
  String? tevdCertificate;
  String? license;
  String? proofOfIdentity;
  String? criminalRecords;

  Documents({
    this.tevdCertificate,
    this.license,
    this.proofOfIdentity,
    this.criminalRecords,
  });

  factory Documents.fromJson(Map<String, dynamic> json) => Documents(
        tevdCertificate: json["tevd_certificate"],
        license: json["license"],
        proofOfIdentity: json["proof_of_identity"],
        criminalRecords: json["criminal_records"],
      );

  Map<String, dynamic> toJson() => {
        "tevd_certificate": tevdCertificate,
        "license": license,
        "proof_of_identity": proofOfIdentity,
        "criminal_records": criminalRecords,
      };
}

class User {
  bool? phoneVerified;
  String? id;
  String? phoneNumber;
  String? email;
  bool? emailVerified;
  String? fullName;
  List<dynamic>? rides;
  int? otp;
  String? fcmToken;
  DateTime? createdAt;
  DateTime? updatedAt;

  User({
    this.phoneVerified,
    this.id,
    this.phoneNumber,
    this.email,
    this.emailVerified,
    this.fullName,
    this.rides,
    this.otp,
    this.fcmToken,
    this.createdAt,
    this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        phoneVerified: json["phone_verified"],
        id: json["_id"],
        phoneNumber: json["phone_number"],
        email: json["email"],
        emailVerified: json["email_verified"],
        fullName: json["full_name"],
        rides: json["rides"] == null
            ? []
            : List<dynamic>.from(json["rides"]!.map((x) => x)),
        otp: json["otp"],
        fcmToken: json["fcm_token"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "phone_verified": phoneVerified,
        "_id": id,
        "phone_number": phoneNumber,
        "email": email,
        "email_verified": emailVerified,
        "full_name": fullName,
        "rides": rides == null ? [] : List<dynamic>.from(rides!.map((x) => x)),
        "otp": otp,
        "fcm_token": fcmToken,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}
