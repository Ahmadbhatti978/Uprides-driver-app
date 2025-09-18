// To parse this JSON data, do
//
//     final approvedListingModel = approvedListingModelFromJson(jsonString);

import 'dart:convert';

ApprovedListingModel approvedListingModelFromJson(String str) =>
    ApprovedListingModel.fromJson(json.decode(str));

String approvedListingModelToJson(ApprovedListingModel data) =>
    json.encode(data.toJson());

class ApprovedListingModel {
  String? message;
  List<Datum>? data;

  ApprovedListingModel({
    this.message,
    this.data,
  });

  factory ApprovedListingModel.fromJson(Map<String, dynamic> json) =>
      ApprovedListingModel(
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  PickupLocation? pickupLocation;
  Benefits? benefits;
  Benefits? requirements;
  String? id;
  String? user;
  Vehicle? vehicle;
  String? fuelType;
  String? pickupAddress;
  String? paymentModel;
  double? rentalAmountRequired;
  double? refundableDeposit;
  String? otherDriverCost;
  String? driverTermsCondition;
  String? otherBenefits;
  bool? availability;
  DateTime? requestAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  Driver? driver;
  String? status;

  Datum({
    this.pickupLocation,
    this.benefits,
    this.requirements,
    this.id,
    this.user,
    this.vehicle,
    this.fuelType,
    this.pickupAddress,
    this.paymentModel,
    this.rentalAmountRequired,
    this.refundableDeposit,
    this.otherDriverCost,
    this.driverTermsCondition,
    this.otherBenefits,
    this.availability,
    this.requestAt,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.driver,
    this.status,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        pickupLocation: json["pickup_location"] == null
            ? null
            : PickupLocation.fromJson(json["pickup_location"]),
        benefits: json["benefits"] == null
            ? null
            : Benefits.fromJson(json["benefits"]),
        requirements: json["requirements"] == null
            ? null
            : Benefits.fromJson(json["requirements"]),
        id: json["_id"],
        user: json["user"],
        vehicle:
            json["vehicle"] == null ? null : Vehicle.fromJson(json["vehicle"]),
        fuelType: json["fuel_type"],
        pickupAddress: json["pickup_address"],
        paymentModel: json["payment_model"],
        rentalAmountRequired: json["rental_amount_required"]?.toDouble(),
        refundableDeposit: json["refundable_deposit"]?.toDouble(),
        otherDriverCost: json["other_driver_cost"],
        driverTermsCondition: json["driver_terms_condition"],
        otherBenefits: json["other_benefits"],
        availability: json["availability"],
        requestAt: json["request_at"] == null
            ? null
            : DateTime.parse(json["request_at"]),
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        driver: json["driver"] == null ? null : Driver.fromJson(json["driver"]),
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "pickup_location": pickupLocation?.toJson(),
        "benefits": benefits?.toJson(),
        "requirements": requirements?.toJson(),
        "_id": id,
        "user": user,
        "vehicle": vehicle?.toJson(),
        "fuel_type": fuelType,
        "pickup_address": pickupAddress,
        "payment_model": paymentModel,
        "rental_amount_required": rentalAmountRequired,
        "refundable_deposit": refundableDeposit,
        "other_driver_cost": otherDriverCost,
        "driver_terms_condition": driverTermsCondition,
        "other_benefits": otherBenefits,
        "availability": availability,
        "request_at": requestAt?.toIso8601String(),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "driver": driver?.toJson(),
        "status": status,
      };
}

class Benefits {
  bool? parking;
  bool? vehicleInsurance;
  bool? driverInsurance;
  bool? maintenance;
  bool? dashcam;
  bool? fuelStipend;

  Benefits({
    this.parking,
    this.vehicleInsurance,
    this.driverInsurance,
    this.maintenance,
    this.dashcam,
    this.fuelStipend,
  });

  factory Benefits.fromJson(Map<String, dynamic> json) => Benefits(
        parking: json["parking"],
        vehicleInsurance: json["vehicle_insurance"],
        driverInsurance: json["driver_insurance"],
        maintenance: json["maintenance"],
        dashcam: json["dashcam"],
        fuelStipend: json["fuel_stipend"],
      );

  Map<String, dynamic> toJson() => {
        "parking": parking,
        "vehicle_insurance": vehicleInsurance,
        "driver_insurance": driverInsurance,
        "maintenance": maintenance,
        "dashcam": dashcam,
        "fuel_stipend": fuelStipend,
      };
}

class Driver {
  String? id;
  String? phoneNumber;
  String? email;
  String? fullName;

  Driver({
    this.id,
    this.phoneNumber,
    this.email,
    this.fullName,
  });

  factory Driver.fromJson(Map<String, dynamic> json) => Driver(
        id: json["_id"],
        phoneNumber: json["phone_number"],
        email: json["email"],
        fullName: json["full_name"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "phone_number": phoneNumber,
        "email": email,
        "full_name": fullName,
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

class Vehicle {
  String? id;
  String? vehicleModel;
  String? brand;
  String? vin;
  String? registrationNumber;
  CreatedBy? createdBy;
  Category? category;
  int? seats;

  Vehicle({
    this.id,
    this.vehicleModel,
    this.brand,
    this.vin,
    this.registrationNumber,
    this.createdBy,
    this.category,
    this.seats,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) => Vehicle(
        id: json["_id"],
        vehicleModel: json["vehicle_model"],
        brand: json["brand"],
        vin: json["vin"],
        registrationNumber: json["registration_number"],
        createdBy: json["created_by"] == null
            ? null
            : CreatedBy.fromJson(json["created_by"]),
        category: json["category"] == null
            ? null
            : Category.fromJson(json["category"]),
        seats: json["seats"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "vehicle_model": vehicleModel,
        "brand": brand,
        "vin": vin,
        "registration_number": registrationNumber,
        "created_by": createdBy?.toJson(),
        "category": category?.toJson(),
        "seats": seats,
      };
}

class Category {
  String? id;
  String? name;
  String? description;

  Category({
    this.id,
    this.name,
    this.description,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json["_id"],
        name: json["name"],
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "description": description,
      };
}

class CreatedBy {
  String? id;
  String? organizationName;
  String? phoneNumber;
  String? email;
  String? address;

  CreatedBy({
    this.id,
    this.organizationName,
    this.phoneNumber,
    this.email,
    this.address,
  });

  factory CreatedBy.fromJson(Map<String, dynamic> json) => CreatedBy(
        id: json["_id"],
        organizationName: json["organization_name"],
        phoneNumber: json["phone_number"],
        email: json["email"],
        address: json["address"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "organization_name": organizationName,
        "phone_number": phoneNumber,
        "email": email,
        "address": address,
      };
}
