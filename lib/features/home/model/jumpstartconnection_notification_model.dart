// To parse this JSON data, do
//
//     final jumpStartConnectionNotification = jumpStartConnectionNotificationFromJson(jsonString);

import 'dart:convert';

JumpStartConnectionNotification jumpStartConnectionNotificationFromJson(
        String str) =>
    JumpStartConnectionNotification.fromJson(json.decode(str));

String jumpStartConnectionNotificationToJson(
        JumpStartConnectionNotification data) =>
    json.encode(data.toJson());

class JumpStartConnectionNotification {
  User? user;
  ServiceData? serviceData;
  String? rideId;
  String? rideType;
  String? distanceFare;
  MapData? mapData;

  JumpStartConnectionNotification({
    this.user,
    this.serviceData,
    this.rideId,
    this.rideType,
    this.distanceFare,
    this.mapData,
  });

  factory JumpStartConnectionNotification.fromJson(Map<String, dynamic> json) =>
      JumpStartConnectionNotification(
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        serviceData: json["service_data"] == null
            ? null
            : ServiceData.fromJson(json["service_data"]),
        rideId: json["ride_id"],
        rideType: json["ride_type"],
        distanceFare: json["distance_fare"],
        mapData:
            json["mapData"] == null ? null : MapData.fromJson(json["mapData"]),
      );

  Map<String, dynamic> toJson() => {
        "user": user?.toJson(),
        "service_data": serviceData?.toJson(),
        "ride_id": rideId,
        "ride_type": rideType,
        "distance_fare": distanceFare,
        "mapData": mapData?.toJson(),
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

class ServiceData {
  CurrentLocation? currentLocation;
  String? model;
  String? vin;

  ServiceData({
    this.currentLocation,
    this.model,
    this.vin,
  });

  factory ServiceData.fromJson(Map<String, dynamic> json) => ServiceData(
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
  double? longitude;
  double? latitude;

  CurrentLocation({
    this.longitude,
    this.latitude,
  });

  factory CurrentLocation.fromJson(Map<String, dynamic> json) =>
      CurrentLocation(
        longitude: json["longitude"]?.toDouble(),
        latitude: json["latitude"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "longitude": longitude,
        "latitude": latitude,
      };
}

class User {
  String? id;
  String? phoneNumber;
  String? email;
  bool? phoneVerified;
  bool? emailVerified;
  String? fullName;
  String? fcmToken;
  int? v;
  DateTime? createdAt;
  int? otp;
  List<dynamic>? rides;
  DateTime? updatedAt;
  String? pin;

  User({
    this.id,
    this.phoneNumber,
    this.email,
    this.phoneVerified,
    this.emailVerified,
    this.fullName,
    this.fcmToken,
    this.v,
    this.createdAt,
    this.otp,
    this.rides,
    this.updatedAt,
    this.pin,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["_id"],
        phoneNumber: json["phone_number"],
        email: json["email"],
        phoneVerified: json["phone_verified"],
        emailVerified: json["email_verified"],
        fullName: json["full_name"],
        fcmToken: json["fcm_token"],
        v: json["__v"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        otp: json["otp"],
        rides: json["rides"] == null
            ? []
            : List<dynamic>.from(json["rides"]!.map((x) => x)),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        pin: json["pin"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "phone_number": phoneNumber,
        "email": email,
        "phone_verified": phoneVerified,
        "email_verified": emailVerified,
        "full_name": fullName,
        "fcm_token": fcmToken,
        "__v": v,
        "createdAt": createdAt?.toIso8601String(),
        "otp": otp,
        "rides": rides == null ? [] : List<dynamic>.from(rides!.map((x) => x)),
        "updatedAt": updatedAt?.toIso8601String(),
        "pin": pin,
      };
}
