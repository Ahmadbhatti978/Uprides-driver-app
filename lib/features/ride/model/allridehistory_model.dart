// To parse this JSON data, do
//
//     final allridehistorymodel = allridehistorymodelFromJson(jsonString);

import 'dart:convert';

Allridehistorymodel allridehistorymodelFromJson(String str) =>
    Allridehistorymodel.fromJson(json.decode(str));

String allridehistorymodelToJson(Allridehistorymodel data) =>
    json.encode(data.toJson());

class Allridehistorymodel {
  List<Ride>? rides;

  Allridehistorymodel({
    this.rides,
  });

  factory Allridehistorymodel.fromJson(Map<String, dynamic> json) =>
      Allridehistorymodel(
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
  String? userId;
  Location? pickupLocation;
  Location? dropoffLocation;
  String? polyline;
  String? pickupAddress;
  String? dropoffAddress;
  double? distanceInKilometers;
  List<Stop>? stops;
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
  String? driverId;
  Payment? payment;
  String? user;
  String? trackingId;
  int? distanceInMeters;
  DateTime? pickupTime;
  String? driver;
  String? pickupCity;
  String? dropoffCity;
  int? chargePerSeat;
  String? description;
  int? totalSeats;
  int? expectedDuration;
  double? distanceInKms;
  bool? completed;
  String? vehicleType;
  DateTime? dated;

  Ride({
    this.id,
    this.userId,
    this.pickupLocation,
    this.dropoffLocation,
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
    this.payment,
    this.user,
    this.trackingId,
    this.distanceInMeters,
    this.pickupTime,
    this.driver,
    this.pickupCity,
    this.dropoffCity,
    this.chargePerSeat,
    this.description,
    this.totalSeats,
    this.expectedDuration,
    this.distanceInKms,
    this.completed,
    this.vehicleType,
    this.dated,
  });

  factory Ride.fromJson(Map<String, dynamic> json) => Ride(
        id: json["_id"],
        userId: json["user_id"],
        pickupLocation: json["pickup_location"] == null
            ? null
            : Location.fromJson(json["pickup_location"]),
        dropoffLocation: json["dropoff_location"] == null
            ? null
            : Location.fromJson(json["dropoff_location"]),
        polyline: json["polyline"],
        pickupAddress: json["pickup_address"],
        dropoffAddress: json["dropoff_address"],
        distanceInKilometers: json["distance_in_kilometers"]?.toDouble(),
        stops: json["stops"] == null
            ? []
            : List<Stop>.from(json["stops"]!.map((x) => Stop.fromJson(x))),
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
        driverId: json["driver_id"],
        payment:
            json["payment"] == null ? null : Payment.fromJson(json["payment"]),
        user: json["user"],
        trackingId: json["tracking_id"],
        distanceInMeters: json["distance_in_meters"],
        pickupTime: json["pickup_time"] == null
            ? null
            : DateTime.parse(json["pickup_time"]),
        driver: json["driver"],
        pickupCity: json["pickup_city"],
        dropoffCity: json["dropoff_city"],
        chargePerSeat: json["charge_per_seat"],
        description: json["description"],
        totalSeats: json["total_seats"],
        expectedDuration: json["expected_duration"],
        distanceInKms: json["distance_in_kms"]?.toDouble(),
        completed: json["completed"],
        vehicleType: json["vehicle_type"],
        dated: json["dated"] == null ? null : DateTime.parse(json["dated"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "user_id": userId,
        "pickup_location": pickupLocation?.toJson(),
        "dropoff_location": dropoffLocation?.toJson(),
        "polyline": polyline,
        "pickup_address": pickupAddress,
        "dropoff_address": dropoffAddress,
        "distance_in_kilometers": distanceInKilometers,
        "stops": stops == null
            ? []
            : List<dynamic>.from(stops!.map((x) => x.toJson())),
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
        "driver_id": driverId,
        "payment": payment?.toJson(),
        "user": user,
        "tracking_id": trackingId,
        "distance_in_meters": distanceInMeters,
        "pickup_time": pickupTime?.toIso8601String(),
        "driver": driver,
        "pickup_city": pickupCity,
        "dropoff_city": dropoffCity,
        "charge_per_seat": chargePerSeat,
        "description": description,
        "total_seats": totalSeats,
        "expected_duration": expectedDuration,
        "distance_in_kms": distanceInKms,
        "completed": completed,
        "vehicle_type": vehicleType,
        "dated": dated?.toIso8601String(),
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

class Payment {
  String? id;
  double? amount;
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
        amount: json["amount"]?.toDouble(),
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

class Stop {
  double? latitude;
  double? longitude;
  String? address;
  String? id;

  Stop({
    this.latitude,
    this.longitude,
    this.address,
    this.id,
  });

  factory Stop.fromJson(Map<String, dynamic> json) => Stop(
        latitude: json["latitude"]?.toDouble(),
        longitude: json["longitude"]?.toDouble(),
        address: json["address"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
        "address": address,
        "_id": id,
      };
}
