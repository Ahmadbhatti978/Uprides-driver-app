// To parse this JSON data, do
//
//     final jumpStartNotification = jumpStartNotificationFromJson(jsonString);

import 'dart:convert';

JumpStartNotification jumpStartNotificationFromJson(String str) =>
    JumpStartNotification.fromJson(json.decode(str));

String jumpStartNotificationToJson(JumpStartNotification data) =>
    json.encode(data.toJson());

class JumpStartNotification {
  String? rideId;
  MapData? mapData;
  int? distanceFare;
  String? driverId;
  JumpstartData? jumpstartData;
  String? rideType;

  JumpStartNotification({
    this.rideId,
    this.mapData,
    this.distanceFare,
    this.driverId,
    this.jumpstartData,
    this.rideType,
  });

  factory JumpStartNotification.fromJson(Map<String, dynamic> json) =>
      JumpStartNotification(
        rideId: json["ride_id"],
        mapData:
            json["mapData"] == null ? null : MapData.fromJson(json["mapData"]),
        distanceFare: json["distance_fare"],
        driverId: json["driver_id"],
        jumpstartData: json["jumpstart_data"] == null
            ? null
            : JumpstartData.fromJson(json["jumpstart_data"]),
        rideType: json["ride_type"],
      );

  Map<String, dynamic> toJson() => {
        "ride_id": rideId,
        "mapData": mapData?.toJson(),
        "distance_fare": distanceFare,
        "driver_id": driverId,
        "jumpstart_data": jumpstartData?.toJson(),
        "ride_type": rideType,
      };
}

class JumpstartData {
  User? user;
  Body? body;

  JumpstartData({
    this.user,
    this.body,
  });

  factory JumpstartData.fromJson(Map<String, dynamic> json) => JumpstartData(
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        body: json["body"] == null ? null : Body.fromJson(json["body"]),
      );

  Map<String, dynamic> toJson() => {
        "user": user?.toJson(),
        "body": body?.toJson(),
      };
}

class Body {
  CurrentLocation? currentLocation;
  String? model;
  String? vin;

  Body({
    this.currentLocation,
    this.model,
    this.vin,
  });

  factory Body.fromJson(Map<String, dynamic> json) => Body(
        currentLocation: json["current_location"] == null
            ? null
            : CurrentLocation.fromJson(json["current_location"]),
        model: json["model"],
        vin: json["vin"],
      );

  Map<String, dynamic> toJson() => {
        "current_location": currentLocation?.toJson(),
        "model": model,
        "vin": vin,
      };
}

class CurrentLocation {
  double? latitude;
  double? longitude;

  CurrentLocation({
    this.latitude,
    this.longitude,
  });

  factory CurrentLocation.fromJson(Map<String, dynamic> json) =>
      CurrentLocation(
        latitude: json["latitude"]?.toDouble(),
        longitude: json["longitude"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
      };
}

class User {
  String? id;
  String? phoneNumber;
  bool? phoneVerified;
  String? email;
  bool? emailVerified;
  String? fullName;
  List<dynamic>? rides;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  int? otp;
  String? fcmToken;

  User({
    this.id,
    this.phoneNumber,
    this.phoneVerified,
    this.email,
    this.emailVerified,
    this.fullName,
    this.rides,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.otp,
    this.fcmToken,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["_id"],
        phoneNumber: json["phone_number"],
        phoneVerified: json["phone_verified"],
        email: json["email"],
        emailVerified: json["email_verified"],
        fullName: json["full_name"],
        rides: json["rides"] == null
            ? []
            : List<dynamic>.from(json["rides"]!.map((x) => x)),
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        otp: json["otp"],
        fcmToken: json["fcm_token"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "phone_number": phoneNumber,
        "phone_verified": phoneVerified,
        "email": email,
        "email_verified": emailVerified,
        "full_name": fullName,
        "rides": rides == null ? [] : List<dynamic>.from(rides!.map((x) => x)),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "otp": otp,
        "fcm_token": fcmToken,
      };
}

class MapData {
  int? distance;
  String? distanceInKm;
  int? duration;
  String? dropoffAddress;
  String? pickupAddress;
  String? polyline;

  MapData({
    this.distance,
    this.distanceInKm,
    this.duration,
    this.dropoffAddress,
    this.pickupAddress,
    this.polyline,
  });

  factory MapData.fromJson(Map<String, dynamic> json) => MapData(
        distance: json["distance"],
        distanceInKm: json["distanceInKm"],
        duration: json["duration"],
        dropoffAddress: json["dropoff_address"],
        pickupAddress: json["pickup_address"],
        polyline: json["polyline"],
      );

  Map<String, dynamic> toJson() => {
        "distance": distance,
        "distanceInKm": distanceInKm,
        "duration": duration,
        "dropoff_address": dropoffAddress,
        "pickup_address": pickupAddress,
        "polyline": polyline,
      };
}
