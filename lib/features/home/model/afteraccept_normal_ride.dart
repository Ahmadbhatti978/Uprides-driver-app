// To parse this JSON data, do
//
//     final afterAcceptNormalRide = afterAcceptNormalRideFromJson(jsonString);

import 'dart:convert';

AfterAcceptNormalRide afterAcceptNormalRideFromJson(String str) =>
    AfterAcceptNormalRide.fromJson(json.decode(str));

String afterAcceptNormalRideToJson(AfterAcceptNormalRide data) =>
    json.encode(data.toJson());

class AfterAcceptNormalRide {
  Customer? customer;
  Ride? ride;
  String? conversationId;
  String? rideService;
  String? driverPolyline;

  AfterAcceptNormalRide({
    this.customer,
    this.ride,
    this.conversationId,
    this.rideService,
    this.driverPolyline,
  });

  factory AfterAcceptNormalRide.fromJson(Map<String, dynamic> json) =>
      AfterAcceptNormalRide(
        customer: json["customer"] == null
            ? null
            : Customer.fromJson(json["customer"]),
        ride: json["ride"] == null ? null : Ride.fromJson(json["ride"]),
        conversationId: json["conversation_id"],
        rideService: json["ride_service"],
        driverPolyline: json["driver_polyline"],
      );

  Map<String, dynamic> toJson() => {
        "customer": customer?.toJson(),
        "ride": ride?.toJson(),
        "conversation_id": conversationId,
        "ride_service": rideService,
        "driver_polyline": driverPolyline,
      };
}

class Customer {
  String? id;
  String? name;
  String? profilePic;
  double? ratings;

  Customer({
    this.id,
    this.name,
    this.profilePic,
    this.ratings,
  });

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
        id: json["id"],
        name: json["name"],
        profilePic: json["profile_pic"],
        ratings: json["ratings"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "profile_pic": profilePic,
        "ratings": ratings,
      };
}

class Ride {
  String? id;
  String? dropoffAddress;
  Location? dropoffLocation;
  String? pickupAddress;
  Location? pickupLocation;
  String? rideTypeName;

  Ride({
    this.id,
    this.dropoffAddress,
    this.dropoffLocation,
    this.pickupAddress,
    this.pickupLocation,
    this.rideTypeName,
  });

  factory Ride.fromJson(Map<String, dynamic> json) => Ride(
        id: json["id"],
        dropoffAddress: json["dropoff_address"],
        dropoffLocation: json["dropoff_location"] == null
            ? null
            : Location.fromJson(json["dropoff_location"]),
        pickupAddress: json["pickup_address"],
        pickupLocation: json["pickup_location"] == null
            ? null
            : Location.fromJson(json["pickup_location"]),
        rideTypeName: json["ride_type_name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "dropoff_address": dropoffAddress,
        "dropoff_location": dropoffLocation?.toJson(),
        "pickup_address": pickupAddress,
        "pickup_location": pickupLocation?.toJson(),
        "ride_type_name": rideTypeName,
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
