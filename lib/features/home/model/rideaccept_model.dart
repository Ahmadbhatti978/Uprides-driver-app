// To parse this JSON data, do
//
//     final rideAcceptedModel = rideAcceptedModelFromJson(jsonString);

import 'dart:convert';

RideAcceptedModel rideAcceptedModelFromJson(String str) =>
    RideAcceptedModel.fromJson(json.decode(str));

String rideAcceptedModelToJson(RideAcceptedModel data) =>
    json.encode(data.toJson());

class RideAcceptedModel {
  Ride? ride;
  bool? petFriendly;
  String? rideType;
  String? toPlPolyline;

  RideAcceptedModel({
    this.ride,
    this.petFriendly,
    this.rideType,
    this.toPlPolyline,
  });

  factory RideAcceptedModel.fromJson(Map<String, dynamic> json) =>
      RideAcceptedModel(
        ride: json["ride"] == null ? null : Ride.fromJson(json["ride"]),
        petFriendly: json["pet_friendly"],
        rideType: json["ride_type"],
        toPlPolyline: json["to_pl_polyline"],
      );

  Map<String, dynamic> toJson() => {
        "ride": ride?.toJson(),
        "pet_friendly": petFriendly,
        "ride_type": rideType,
        "to_pl_polyline": toPlPolyline,
      };
}

class Ride {
  Location? pickupLocation;
  Location? dropoffLocation;
  String? id;
  UserId? userId;
  String? polyline;
  String? pickupAddress;
  String? dropoffAddress;
  double? distanceInKilometers;
  List<List<dynamic>>? stops;
  double? fare;
  int? waitingCharges;
  String? status;
  String? rideType;
  dynamic scheduledTime;
  String? carType;
  String? rideRequestId;
  dynamic cancelReason;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Ride({
    this.pickupLocation,
    this.dropoffLocation,
    this.id,
    this.userId,
    this.polyline,
    this.pickupAddress,
    this.dropoffAddress,
    this.distanceInKilometers,
    this.stops,
    this.fare,
    this.waitingCharges,
    this.status,
    this.rideType,
    this.scheduledTime,
    this.carType,
    this.rideRequestId,
    this.cancelReason,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Ride.fromJson(Map<String, dynamic> json) => Ride(
        pickupLocation: json["pickup_location"] == null
            ? null
            : Location.fromJson(json["pickup_location"]),
        dropoffLocation: json["dropoff_location"] == null
            ? null
            : Location.fromJson(json["dropoff_location"]),
        id: json["_id"],
        userId:
            json["user_id"] == null ? null : UserId.fromJson(json["user_id"]),
        polyline: json["polyline"],
        pickupAddress: json["pickup_address"],
        dropoffAddress: json["dropoff_address"],
        distanceInKilometers: json["distance_in_kilometers"]?.toDouble(),
        stops: json["stops"] == null
            ? []
            : List<List<dynamic>>.from(
                json["stops"]!.map((x) => List<dynamic>.from(x.map((x) => x)))),
        fare: json["fare"]?.toDouble(),
        waitingCharges: json["waiting_charges"],
        status: json["status"],
        rideType: json["ride_type"],
        scheduledTime: json["scheduled_time"],
        carType: json["car_type"],
        rideRequestId: json["ride_request_id"],
        cancelReason: json["cancel_reason"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "pickup_location": pickupLocation?.toJson(),
        "dropoff_location": dropoffLocation?.toJson(),
        "_id": id,
        "user_id": userId?.toJson(),
        "polyline": polyline,
        "pickup_address": pickupAddress,
        "dropoff_address": dropoffAddress,
        "distance_in_kilometers": distanceInKilometers,
        "stops": stops == null
            ? []
            : List<dynamic>.from(
                stops!.map((x) => List<dynamic>.from(x.map((x) => x)))),
        "fare": fare,
        "waiting_charges": waitingCharges,
        "status": status,
        "ride_type": rideType,
        "scheduled_time": scheduledTime,
        "car_type": carType,
        "ride_request_id": rideRequestId,
        "cancel_reason": cancelReason,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Location {
  double? latitude;
  double? longitude;

  Location({
    this.latitude,
    this.longitude,
  });

  factory Location.fromJson(Map<String, dynamic> json) => Location(
        latitude: json["latitude"]?.toDouble(),
        longitude: json["longitude"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
      };
}

class UserId {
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

  UserId({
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

  factory UserId.fromJson(Map<String, dynamic> json) => UserId(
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
