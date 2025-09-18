// To parse this JSON data, do
//
//     final afterRideAcceptedModel = afterRideAcceptedModelFromJson(jsonString);

import 'dart:convert';

AfterRideAcceptedModel afterRideAcceptedModelFromJson(String str) =>
    AfterRideAcceptedModel.fromJson(json.decode(str));

String afterRideAcceptedModelToJson(AfterRideAcceptedModel data) =>
    json.encode(data.toJson());

class AfterRideAcceptedModel {
  String? message;
  Ride? ride;

  AfterRideAcceptedModel({
    this.message,
    this.ride,
  });

  factory AfterRideAcceptedModel.fromJson(Map<String, dynamic> json) =>
      AfterRideAcceptedModel(
        message: json["message"],
        ride: json["ride"] == null ? null : Ride.fromJson(json["ride"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "ride": ride?.toJson(),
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
  List<dynamic>? stops;
  double? fare;
  int? waitingCharges;
  String? status;
  String? rideType;
  dynamic scheduledTime;
  CarType? carType;
  String? rideRequestId;
  dynamic cancelReason;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? driverId;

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
    this.driverId,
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
            : List<dynamic>.from(json["stops"]!.map((x) => x)),
        fare: json["fare"]?.toDouble(),
        waitingCharges: json["waiting_charges"],
        status: json["status"],
        rideType: json["ride_type"],
        scheduledTime: json["scheduled_time"],
        carType: json["car_type"] == null
            ? null
            : CarType.fromJson(json["car_type"]),
        rideRequestId: json["ride_request_id"],
        cancelReason: json["cancel_reason"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        v: json["__v"],
        driverId: json["driver_id"],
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
        "stops": stops == null ? [] : List<dynamic>.from(stops!.map((x) => x)),
        "fare": fare,
        "waiting_charges": waitingCharges,
        "status": status,
        "ride_type": rideType,
        "scheduled_time": scheduledTime,
        "car_type": carType?.toJson(),
        "ride_request_id": rideRequestId,
        "cancel_reason": cancelReason,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "__v": v,
        "driver_id": driverId,
      };
}

class CarType {
  String? id;
  String? name;
  String? description;
  String? createdBy;
  DateTime? createdAt;
  DateTime? updatedAt;

  CarType({
    this.id,
    this.name,
    this.description,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
  });

  factory CarType.fromJson(Map<String, dynamic> json) => CarType(
        id: json["_id"],
        name: json["name"],
        description: json["description"],
        createdBy: json["created_by"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "description": description,
        "created_by": createdBy,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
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
  bool? phoneVerified;
  String? email;
  bool? emailVerified;
  String? fullName;
  List<dynamic>? rides;
  String? fcmToken;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  UserId({
    this.id,
    this.phoneNumber,
    this.phoneVerified,
    this.email,
    this.emailVerified,
    this.fullName,
    this.rides,
    this.fcmToken,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory UserId.fromJson(Map<String, dynamic> json) => UserId(
        id: json["_id"],
        phoneNumber: json["phone_number"],
        phoneVerified: json["phone_verified"],
        email: json["email"],
        emailVerified: json["email_verified"],
        fullName: json["full_name"],
        rides: json["rides"] == null
            ? []
            : List<dynamic>.from(json["rides"]!.map((x) => x)),
        fcmToken: json["fcm_token"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "phone_number": phoneNumber,
        "phone_verified": phoneVerified,
        "email": email,
        "email_verified": emailVerified,
        "full_name": fullName,
        "rides": rides == null ? [] : List<dynamic>.from(rides!.map((x) => x)),
        "fcm_token": fcmToken,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
