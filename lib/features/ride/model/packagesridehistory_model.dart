// To parse this JSON data, do
//
//     final packagesridehistorymodel = packagesridehistorymodelFromJson(jsonString);

import 'dart:convert';

Packagesridehistorymodel packagesridehistorymodelFromJson(String str) =>
    Packagesridehistorymodel.fromJson(json.decode(str));

String packagesridehistorymodelToJson(Packagesridehistorymodel data) =>
    json.encode(data.toJson());

class Packagesridehistorymodel {
  List<Ride>? rides;

  Packagesridehistorymodel({
    this.rides,
  });

  factory Packagesridehistorymodel.fromJson(Map<String, dynamic> json) =>
      Packagesridehistorymodel(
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
  String? user;
  String? trackingId;
  String? status;
  Location? pickupLocation;
  int? distanceInMeters;
  String? polyline;
  DateTime? pickupTime;
  int? v;
  String? driver;
  String? pickupAddress;
  Payment? payment;
  List<Package>? packages;

  Ride({
    this.id,
    this.user,
    this.trackingId,
    this.status,
    this.pickupLocation,
    this.distanceInMeters,
    this.polyline,
    this.pickupTime,
    this.v,
    this.driver,
    this.pickupAddress,
    this.payment,
    this.packages,
  });

  factory Ride.fromJson(Map<String, dynamic> json) => Ride(
        id: json["_id"],
        user: json["user"],
        trackingId: json["tracking_id"],
        status: json["status"],
        pickupLocation: json["pickup_location"] == null
            ? null
            : Location.fromJson(json["pickup_location"]),
        distanceInMeters: json["distance_in_meters"],
        polyline: json["polyline"],
        pickupTime: json["pickup_time"] == null
            ? null
            : DateTime.parse(json["pickup_time"]),
        v: json["__v"],
        driver: json["driver"],
        pickupAddress: json["pickup_address"],
        payment:
            json["payment"] == null ? null : Payment.fromJson(json["payment"]),
        packages: json["packages"] == null
            ? []
            : List<Package>.from(
                json["packages"]!.map((x) => Package.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "user": user,
        "tracking_id": trackingId,
        "status": status,
        "pickup_location": pickupLocation?.toJson(),
        "distance_in_meters": distanceInMeters,
        "polyline": polyline,
        "pickup_time": pickupTime?.toIso8601String(),
        "__v": v,
        "driver": driver,
        "pickup_address": pickupAddress,
        "payment": payment?.toJson(),
        "packages": packages == null
            ? []
            : List<dynamic>.from(packages!.map((x) => x.toJson())),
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
  String? packageTid;
  String? packageType;
  int? order;
  List<dynamic>? media;
  int? v;
  String? deliveryAdddress;
  String? deliveryAddress;

  Package({
    this.recieverDetails,
    this.deliveryLocation,
    this.dimensions,
    this.charges,
    this.driverRemarks,
    this.id,
    this.packageRide,
    this.packageStatus,
    this.packageTid,
    this.packageType,
    this.order,
    this.media,
    this.v,
    this.deliveryAdddress,
    this.deliveryAddress,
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
        packageTid: json["package_tid"],
        packageType: json["package_type"],
        order: json["order"],
        media: json["media"] == null
            ? []
            : List<dynamic>.from(json["media"]!.map((x) => x)),
        v: json["__v"],
        deliveryAdddress: json["delivery_adddress"],
        deliveryAddress: json["delivery_address"],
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
        "package_tid": packageTid,
        "package_type": packageType,
        "order": order,
        "media": media == null ? [] : List<dynamic>.from(media!.map((x) => x)),
        "__v": v,
        "delivery_adddress": deliveryAdddress,
        "delivery_address": deliveryAddress,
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
