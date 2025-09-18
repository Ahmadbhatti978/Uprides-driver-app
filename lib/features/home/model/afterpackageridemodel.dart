// To parse this JSON data, do
//
//     final afterPackageRideAcceptModel = afterPackageRideAcceptModelFromJson(jsonString);

import 'dart:convert';

AfterPackageRideAcceptModel afterPackageRideAcceptModelFromJson(String str) =>
    AfterPackageRideAcceptModel.fromJson(json.decode(str));

String afterPackageRideAcceptModelToJson(AfterPackageRideAcceptModel data) =>
    json.encode(data.toJson());

class AfterPackageRideAcceptModel {
  String? message;
  Ride? ride;

  AfterPackageRideAcceptModel({
    this.message,
    this.ride,
  });

  factory AfterPackageRideAcceptModel.fromJson(Map<String, dynamic> json) =>
      AfterPackageRideAcceptModel(
        message: json["message"],
        ride: json["ride"] == null ? null : Ride.fromJson(json["ride"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "ride": ride?.toJson(),
      };
}

class Ride {
  PickupLocation? pickupLocation;
  String? id;
  String? user;
  String? trackingId;
  String? status;
  String? pickupAddress;
  int? distanceInMeters;
  String? polyline;
  DateTime? pickupTime;
  int? v;
  String? driver;

  Ride({
    this.pickupLocation,
    this.id,
    this.user,
    this.trackingId,
    this.status,
    this.pickupAddress,
    this.distanceInMeters,
    this.polyline,
    this.pickupTime,
    this.v,
    this.driver,
  });

  factory Ride.fromJson(Map<String, dynamic> json) => Ride(
        pickupLocation: json["pickup_location"] == null
            ? null
            : PickupLocation.fromJson(json["pickup_location"]),
        id: json["_id"],
        user: json["user"],
        trackingId: json["tracking_id"],
        status: json["status"],
        pickupAddress: json["pickup_address"],
        distanceInMeters: json["distance_in_meters"],
        polyline: json["polyline"],
        pickupTime: json["pickup_time"] == null
            ? null
            : DateTime.parse(json["pickup_time"]),
        v: json["__v"],
        driver: json["driver"],
      );

  Map<String, dynamic> toJson() => {
        "pickup_location": pickupLocation?.toJson(),
        "_id": id,
        "user": user,
        "tracking_id": trackingId,
        "status": status,
        "pickup_address": pickupAddress,
        "distance_in_meters": distanceInMeters,
        "polyline": polyline,
        "pickup_time": pickupTime?.toIso8601String(),
        "__v": v,
        "driver": driver,
      };
}

class PickupLocation {
  double? longitude;
  double? latitude;

  PickupLocation({
    this.longitude,
    this.latitude,
  });

  factory PickupLocation.fromJson(Map<String, dynamic> json) => PickupLocation(
        longitude: json["longitude"]?.toDouble(),
        latitude: json["latitude"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "longitude": longitude,
        "latitude": latitude,
      };
}
