// To parse this JSON data, do
//
//     final intercityRideCancelModel = intercityRideCancelModelFromJson(jsonString);

import 'dart:convert';

IntercityRideCancelModel intercityRideCancelModelFromJson(String str) =>
    IntercityRideCancelModel.fromJson(json.decode(str));

String intercityRideCancelModelToJson(IntercityRideCancelModel data) =>
    json.encode(data.toJson());

class IntercityRideCancelModel {
  List<Ride>? ride;

  IntercityRideCancelModel({
    this.ride,
  });

  factory IntercityRideCancelModel.fromJson(Map<String, dynamic> json) =>
      IntercityRideCancelModel(
        ride: json["ride"] == null
            ? []
            : List<Ride>.from(json["ride"]!.map((x) => Ride.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "ride": ride == null
            ? []
            : List<dynamic>.from(ride!.map((x) => x.toJson())),
      };
}

class Ride {
  Location? pickupLocation;
  Location? dropoffLocation;
  String? id;
  String? driver;
  String? pickupCity;
  String? dropoffCity;
  String? pickupAddress;
  String? dropoffAddress;
  int? chargePerSeat;
  String? description;
  int? totalSeats;
  int? expectedDuration;
  double? distanceInKms;
  bool? completed;
  String? vehicleType;
  DateTime? dated;
  int? v;
  String? cancellationReason;
  String? rideStatus;
  DateTime? cancellationDate;

  Ride({
    this.pickupLocation,
    this.dropoffLocation,
    this.id,
    this.driver,
    this.pickupCity,
    this.dropoffCity,
    this.pickupAddress,
    this.dropoffAddress,
    this.chargePerSeat,
    this.description,
    this.totalSeats,
    this.expectedDuration,
    this.distanceInKms,
    this.completed,
    this.vehicleType,
    this.dated,
    this.v,
    this.cancellationReason,
    this.rideStatus,
    this.cancellationDate,
  });

  factory Ride.fromJson(Map<String, dynamic> json) => Ride(
        pickupLocation: json["pickup_location"] == null
            ? null
            : Location.fromJson(json["pickup_location"]),
        dropoffLocation: json["dropoff_location"] == null
            ? null
            : Location.fromJson(json["dropoff_location"]),
        id: json["_id"],
        driver: json["driver"],
        pickupCity: json["pickup_city"],
        dropoffCity: json["dropoff_city"],
        pickupAddress: json["pickup_address"],
        dropoffAddress: json["dropoff_address"],
        chargePerSeat: json["charge_per_seat"],
        description: json["description"],
        totalSeats: json["total_seats"],
        expectedDuration: json["expected_duration"],
        distanceInKms: json["distance_in_kms"]?.toDouble(),
        completed: json["completed"],
        vehicleType: json["vehicle_type"],
        dated: json["dated"] == null ? null : DateTime.parse(json["dated"]),
        v: json["__v"],
        cancellationReason: json["cancellation_reason"],
        rideStatus: json["ride_status"],
        cancellationDate: json["cancellation_date"] == null
            ? null
            : DateTime.parse(json["cancellation_date"]),
      );

  Map<String, dynamic> toJson() => {
        "pickup_location": pickupLocation?.toJson(),
        "dropoff_location": dropoffLocation?.toJson(),
        "_id": id,
        "driver": driver,
        "pickup_city": pickupCity,
        "dropoff_city": dropoffCity,
        "pickup_address": pickupAddress,
        "dropoff_address": dropoffAddress,
        "charge_per_seat": chargePerSeat,
        "description": description,
        "total_seats": totalSeats,
        "expected_duration": expectedDuration,
        "distance_in_kms": distanceInKms,
        "completed": completed,
        "vehicle_type": vehicleType,
        "dated": dated?.toIso8601String(),
        "__v": v,
        "cancellation_reason": cancellationReason,
        "ride_status": rideStatus,
        "cancellation_date": cancellationDate?.toIso8601String(),
      };
}

class Location {
  double? longitude;
  double? latitude;

  Location({
    this.longitude,
    this.latitude,
  });

  factory Location.fromJson(Map<String, dynamic> json) => Location(
        longitude: json["longitude"]?.toDouble(),
        latitude: json["latitude"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "longitude": longitude,
        "latitude": latitude,
      };
}
