// To parse this JSON data, do
//
//     final intracityridehistorymodel = intracityridehistorymodelFromJson(jsonString);

import 'dart:convert';

Intracityridehistorymodel intracityridehistorymodelFromJson(String str) =>
    Intracityridehistorymodel.fromJson(json.decode(str));

String intracityridehistorymodelToJson(Intracityridehistorymodel data) =>
    json.encode(data.toJson());

class Intracityridehistorymodel {
  List<Ride>? rides;

  Intracityridehistorymodel({
    this.rides,
  });

  factory Intracityridehistorymodel.fromJson(Map<String, dynamic> json) =>
      Intracityridehistorymodel(
        rides: json["rides"] == null
            ? []
            : List<Ride>.from(json["rides"]!.map((x) => Ride.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "rides": rides == null
            ? []
            : List<dynamic>.from(rides!.map((x) => x.toJson())),
      };
}

class Ride {
  String? id;
  String? driver;
  Location? pickupLocation;
  Location? dropoffLocation;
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
  Payment? payment;

  Ride({
    this.id,
    this.driver,
    this.pickupLocation,
    this.dropoffLocation,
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
    this.payment,
  });

  factory Ride.fromJson(Map<String, dynamic> json) => Ride(
        id: json["_id"],
        driver: json["driver"],
        pickupLocation: json["pickup_location"] == null
            ? null
            : Location.fromJson(json["pickup_location"]),
        dropoffLocation: json["dropoff_location"] == null
            ? null
            : Location.fromJson(json["dropoff_location"]),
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
        payment:
            json["payment"] == null ? null : Payment.fromJson(json["payment"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "driver": driver,
        "pickup_location": pickupLocation?.toJson(),
        "dropoff_location": dropoffLocation?.toJson(),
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
        "payment": payment?.toJson(),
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

class Payment {
  String? id;
  int? amount;
  String? currency;
  String? user;
  String? status;
  List<Item>? items;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Payment({
    this.id,
    this.amount,
    this.currency,
    this.user,
    this.status,
    this.items,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Payment.fromJson(Map<String, dynamic> json) => Payment(
        id: json["_id"],
        amount: json["amount"],
        currency: json["currency"],
        user: json["user"],
        status: json["status"],
        items: json["items"] == null
            ? []
            : List<Item>.from(json["items"]!.map((x) => Item.fromJson(x))),
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "amount": amount,
        "currency": currency,
        "user": user,
        "status": status,
        "items": items == null
            ? []
            : List<dynamic>.from(items!.map((x) => x.toJson())),
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Item {
  String? itemId;
  String? productType;
  String? id;

  Item({
    this.itemId,
    this.productType,
    this.id,
  });

  factory Item.fromJson(Map<String, dynamic> json) => Item(
        itemId: json["id"],
        productType: json["productType"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": itemId,
        "productType": productType,
        "_id": id,
      };
}
