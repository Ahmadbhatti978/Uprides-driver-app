// To parse this JSON data, do
//
//     final specificIntercityRideModel = specificIntercityRideModelFromJson(jsonString);

import 'dart:convert';

SpecificIntercityRideModel specificIntercityRideModelFromJson(String str) =>
    SpecificIntercityRideModel.fromJson(json.decode(str));

String specificIntercityRideModelToJson(SpecificIntercityRideModel data) =>
    json.encode(data.toJson());

class SpecificIntercityRideModel {
  Ride? ride;
  List<Passenger>? passengers;

  SpecificIntercityRideModel({
    this.ride,
    this.passengers,
  });

  factory SpecificIntercityRideModel.fromJson(Map<String, dynamic> json) =>
      SpecificIntercityRideModel(
        ride: json["ride"] == null ? null : Ride.fromJson(json["ride"]),
        passengers: json["passengers"] == null
            ? []
            : List<Passenger>.from(
                json["passengers"]!.map((x) => Passenger.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "ride": ride?.toJson(),
        "passengers": passengers == null
            ? []
            : List<dynamic>.from(passengers!.map((x) => x.toJson())),
      };
}

class Passenger {
  String? id;
  Rider? rider;
  BookedBy? bookedBy;
  String? scheduledBy;
  String? ticketId;
  String? intracityId;
  String? boardingStatus;
  int? v;

  Passenger({
    this.id,
    this.rider,
    this.bookedBy,
    this.scheduledBy,
    this.ticketId,
    this.intracityId,
    this.boardingStatus,
    this.v,
  });

  factory Passenger.fromJson(Map<String, dynamic> json) => Passenger(
        id: json["_id"],
        rider: json["rider"] == null ? null : Rider.fromJson(json["rider"]),
        bookedBy: json["booked_by"] == null
            ? null
            : BookedBy.fromJson(json["booked_by"]),
        scheduledBy: json["scheduled_by"],
        ticketId: json["ticket_id"],
        intracityId: json["intracity_id"],
        boardingStatus: json["boardingStatus"],
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "rider": rider?.toJson(),
        "booked_by": bookedBy?.toJson(),
        "scheduled_by": scheduledBy,
        "ticket_id": ticketId,
        "intracity_id": intracityId,
        "boardingStatus": boardingStatus,
        "__v": v,
      };
}

class BookedBy {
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

  BookedBy({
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
  });

  factory BookedBy.fromJson(Map<String, dynamic> json) => BookedBy(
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
      };
}

class Rider {
  String? id;
  String? phone;
  String? rel;
  int? v;
  String? fullName;

  Rider({
    this.id,
    this.phone,
    this.rel,
    this.v,
    this.fullName,
  });

  factory Rider.fromJson(Map<String, dynamic> json) => Rider(
        id: json["_id"],
        phone: json["phone"],
        rel: json["rel"],
        v: json["__v"],
        fullName: json["full_name"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "phone": phone,
        "rel": rel,
        "__v": v,
        "full_name": fullName,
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
