// To parse this JSON data, do
//
//     final packagesNotificationModel = packagesNotificationModelFromJson(jsonString);

import 'dart:convert';

PackagesNotificationModel packagesNotificationModelFromJson(String str) =>
    PackagesNotificationModel.fromJson(json.decode(str));

String packagesNotificationModelToJson(PackagesNotificationModel data) =>
    json.encode(data.toJson());

class PackagesNotificationModel {
  Ride? ride;
  bool? petFriendly;
  String? rideType;
  String? toPlPolyline;

  PackagesNotificationModel({
    this.ride,
    this.petFriendly,
    this.rideType,
    this.toPlPolyline,
  });

  factory PackagesNotificationModel.fromJson(Map<String, dynamic> json) =>
      PackagesNotificationModel(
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
  PackageRide? packageRide;
  List<Package>? packages;
  Location? pickupLocation;

  Ride({
    this.packageRide,
    this.packages,
    this.pickupLocation,
  });

  factory Ride.fromJson(Map<String, dynamic> json) => Ride(
        packageRide: json["package_ride"] == null
            ? null
            : PackageRide.fromJson(json["package_ride"]),
        packages: json["packages"] == null
            ? []
            : List<Package>.from(
                json["packages"]!.map((x) => Package.fromJson(x))),
        pickupLocation: json["pickup_location"] == null
            ? null
            : Location.fromJson(json["pickup_location"]),
      );

  Map<String, dynamic> toJson() => {
        "package_ride": packageRide?.toJson(),
        "packages": packages == null
            ? []
            : List<dynamic>.from(packages!.map((x) => x.toJson())),
        "pickup_location": pickupLocation?.toJson(),
      };
}

class PackageRide {
  Location? pickupLocation;
  String? id;
  String? user;
  String? trackingId;
  String? status;
  String? pickupAddress;
  int? distanceInMeters;
  String? polyline;
  DateTime? pickupTime;
  int? v;

  PackageRide({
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
  });

  factory PackageRide.fromJson(Map<String, dynamic> json) => PackageRide(
        pickupLocation: json["pickup_location"] == null
            ? null
            : Location.fromJson(json["pickup_location"]),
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

class Package {
  RecieverDetails? recieverDetails;
  Location? deliveryLocation;
  Dimensions? dimensions;
  Charges? charges;
  DriverRemarks? driverRemarks;
  String? id;
  String? packageRide;
  String? packageStatus;
  String? deliveryAddress;
  String? packageTid;
  String? packageType;
  int? order;
  List<dynamic>? media;
  int? v;

  Package({
    this.recieverDetails,
    this.deliveryLocation,
    this.dimensions,
    this.charges,
    this.driverRemarks,
    this.id,
    this.packageRide,
    this.packageStatus,
    this.deliveryAddress,
    this.packageTid,
    this.packageType,
    this.order,
    this.media,
    this.v,
  });

  factory Package.fromJson(Map<String, dynamic> json) => Package(
        recieverDetails: json["reciever_details"] == null
            ? null
            : RecieverDetails.fromJson(json["reciever_details"]),
        deliveryLocation: json["delivery_location"] == null
            ? null
            : Location.fromJson(json["delivery_location"]),
        dimensions: json["dimensions"] == null
            ? null
            : Dimensions.fromJson(json["dimensions"]),
        charges:
            json["charges"] == null ? null : Charges.fromJson(json["charges"]),
        driverRemarks: json["driver_remarks"] == null
            ? null
            : DriverRemarks.fromJson(json["driver_remarks"]),
        id: json["_id"],
        packageRide: json["package_ride"],
        packageStatus: json["package_status"],
        deliveryAddress: json["delivery_address"],
        packageTid: json["package_tid"],
        packageType: json["package_type"],
        order: json["order"],
        media: json["media"] == null
            ? []
            : List<dynamic>.from(json["media"]!.map((x) => x)),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "reciever_details": recieverDetails?.toJson(),
        "delivery_location": deliveryLocation?.toJson(),
        "dimensions": dimensions?.toJson(),
        "charges": charges?.toJson(),
        "driver_remarks": driverRemarks?.toJson(),
        "_id": id,
        "package_ride": packageRide,
        "package_status": packageStatus,
        "delivery_address": deliveryAddress,
        "package_tid": packageTid,
        "package_type": packageType,
        "order": order,
        "media": media == null ? [] : List<dynamic>.from(media!.map((x) => x)),
        "__v": v,
      };
}

class Charges {
  int? amount;
  String? currency;
  String? payment;

  Charges({
    this.amount,
    this.currency,
    this.payment,
  });

  factory Charges.fromJson(Map<String, dynamic> json) => Charges(
        amount: json["amount"],
        currency: json["currency"],
        payment: json["payment"],
      );

  Map<String, dynamic> toJson() => {
        "amount": amount,
        "currency": currency,
        "payment": payment,
      };
}

class Dimensions {
  int? width;
  int? height;
  int? weight;

  Dimensions({
    this.width,
    this.height,
    this.weight,
  });

  factory Dimensions.fromJson(Map<String, dynamic> json) => Dimensions(
        width: json["width"],
        height: json["height"],
        weight: json["weight"],
      );

  Map<String, dynamic> toJson() => {
        "width": width,
        "height": height,
        "weight": weight,
      };
}

class DriverRemarks {
  List<dynamic>? media;

  DriverRemarks({
    this.media,
  });

  factory DriverRemarks.fromJson(Map<String, dynamic> json) => DriverRemarks(
        media: json["media"] == null
            ? []
            : List<dynamic>.from(json["media"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "media": media == null ? [] : List<dynamic>.from(media!.map((x) => x)),
      };
}

class RecieverDetails {
  String? fullName;
  String? phoneNumber;
  bool? regOnDb;

  RecieverDetails({
    this.fullName,
    this.phoneNumber,
    this.regOnDb,
  });

  factory RecieverDetails.fromJson(Map<String, dynamic> json) =>
      RecieverDetails(
        fullName: json["full_name"],
        phoneNumber: json["phone_number"],
        regOnDb: json["reg_on_db"],
      );

  Map<String, dynamic> toJson() => {
        "full_name": fullName,
        "phone_number": phoneNumber,
        "reg_on_db": regOnDb,
      };
}
