// To parse this JSON data, do
//
//     final vehicleModel = vehicleModelFromJson(jsonString);

import 'dart:convert';

VehicleModel vehicleModelFromJson(String str) =>
    VehicleModel.fromJson(json.decode(str));

String vehicleModelToJson(VehicleModel data) => json.encode(data.toJson());

class VehicleModel {
  bool? success;
  String? message;
  Data? data;

  VehicleModel({
    this.success,
    this.message,
    this.data,
  });

  factory VehicleModel.fromJson(Map<String, dynamic> json) => VehicleModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  AssignmentDetails? assignmentDetails;
  OrganizationDetails? organizationDetails;

  Data({
    this.assignmentDetails,
    this.organizationDetails,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        assignmentDetails: json["assignment_details"] == null
            ? null
            : AssignmentDetails.fromJson(json["assignment_details"]),
        organizationDetails: json["organization_details"] == null
            ? null
            : OrganizationDetails.fromJson(json["organization_details"]),
      );

  Map<String, dynamic> toJson() => {
        "assignment_details": assignmentDetails?.toJson(),
        "organization_details": organizationDetails?.toJson(),
      };
}

class AssignmentDetails {
  String? id;
  String? driverId;
  String? organizationId;
  VehicleId? vehicleId;
  int? v;
  DateTime? createdAt;
  bool? isActive;
  bool? isDeleted;
  bool? isListing;
  DateTime? updatedAt;
  String? conversationId;

  AssignmentDetails({
    this.id,
    this.driverId,
    this.organizationId,
    this.vehicleId,
    this.v,
    this.createdAt,
    this.isActive,
    this.isDeleted,
    this.isListing,
    this.updatedAt,
    this.conversationId,
  });

  factory AssignmentDetails.fromJson(Map<String, dynamic> json) =>
      AssignmentDetails(
        id: json["_id"],
        driverId: json["driver_id"],
        organizationId: json["organization_id"],
        vehicleId: json["vehicle_id"] == null
            ? null
            : VehicleId.fromJson(json["vehicle_id"]),
        v: json["__v"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        isActive: json["is_active"],
        isDeleted: json["is_deleted"],
        isListing: json["is_listing"],
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        conversationId: json["conversation_id"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "driver_id": driverId,
        "organization_id": organizationId,
        "vehicle_id": vehicleId?.toJson(),
        "__v": v,
        "createdAt": createdAt?.toIso8601String(),
        "is_active": isActive,
        "is_deleted": isDeleted,
        "is_listing": isListing,
        "updatedAt": updatedAt?.toIso8601String(),
        "conversation_id": conversationId,
      };
}

class VehicleId {
  String? id;
  String? organizationId;
  String? registrationNumber;
  String? vin;
  String? vehicleType;
  String? brandName;
  int? seats;
  String? vehicleImage;
  String? model;
  String? color;
  String? vehicleId;
  String? status;
  bool? isPetFriendly;
  bool? isAssist;
  bool? isJumpstart;
  bool? isListing;
  bool? isBoldMiles;
  int? rentalSecurityDeposit;
  int? rentalDailyCharges;
  bool? isActive;
  bool? isBlocked;
  bool? isDeleted;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  RideTypeCategory? rideTypeCategory;

  VehicleId({
    this.id,
    this.organizationId,
    this.registrationNumber,
    this.vin,
    this.vehicleType,
    this.brandName,
    this.seats,
    this.vehicleImage,
    this.model,
    this.color,
    this.vehicleId,
    this.status,
    this.isPetFriendly,
    this.isAssist,
    this.isJumpstart,
    this.isListing,
    this.isBoldMiles,
    this.rentalSecurityDeposit,
    this.rentalDailyCharges,
    this.isActive,
    this.isBlocked,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.rideTypeCategory,
  });

  factory VehicleId.fromJson(Map<String, dynamic> json) => VehicleId(
        id: json["_id"],
        organizationId: json["organization_id"],
        registrationNumber: json["registration_number"],
        vin: json["vin"],
        vehicleType: json["vehicle_type"],
        brandName: json["brand_name"],
        seats: json["seats"],
        vehicleImage: json["vehicle_image"],
        model: json["vehicle_model"],
        color: json["color"],
        vehicleId: json["vehicle_id"],
        status: json["status"],
        isPetFriendly: json["is_pet_friendly"],
        isAssist: json["is_assist"],
        isJumpstart: json["is_jumpstart"],
        isListing: json["is_listing"],
        isBoldMiles: json["is_bold_miles"],
        rentalSecurityDeposit: json["rental_security_deposit"],
        rentalDailyCharges: json["rental_daily_charges"],
        isActive: json["is_active"],
        isBlocked: json["is_blocked"],
        isDeleted: json["is_deleted"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        rideTypeCategory: json["ride_type_category"] == null
            ? null
            : RideTypeCategory.fromJson(json["ride_type_category"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "organization_id": organizationId,
        "registration_number": registrationNumber,
        "vin": vin,
        "vehicle_type": vehicleType,
        "brand_name": brandName,
        "seats": seats,
        "vehicle_image": vehicleImage,
        "model": model,
        "color": color,
        "vehicle_id": vehicleId,
        "status": status,
        "is_pet_friendly": isPetFriendly,
        "is_assist": isAssist,
        "is_jumpstart": isJumpstart,
        "is_listing": isListing,
        "is_bold_miles": isBoldMiles,
        "rental_security_deposit": rentalSecurityDeposit,
        "rental_daily_charges": rentalDailyCharges,
        "is_active": isActive,
        "is_blocked": isBlocked,
        "is_deleted": isDeleted,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "ride_type_category": rideTypeCategory?.toJson(),
      };
}

class RideTypeCategory {
  String? typeId;
  String? type;

  RideTypeCategory({
    this.typeId,
    this.type,
  });

  factory RideTypeCategory.fromJson(Map<String, dynamic> json) =>
      RideTypeCategory(
        typeId: json["type_id"],
        type: json["type"],
      );

  Map<String, dynamic> toJson() => {
        "type_id": typeId,
        "type": type,
      };
}

class OrganizationDetails {
  String? id;
  String? name;
  String? profilePic;
  String? email;
  String? country;
  Address? address;

  OrganizationDetails({
    this.id,
    this.name,
    this.profilePic,
    this.email,
    this.country,
    this.address,
  });

  factory OrganizationDetails.fromJson(Map<String, dynamic> json) =>
      OrganizationDetails(
        id: json["_id"],
        name: json["name"],
        profilePic: json["profile_pic"],
        email: json["email"],
        country: json["country"],
        address:
            json["address"] == null ? null : Address.fromJson(json["address"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "profile_pic": profilePic,
        "email": email,
        "country": country,
        "address": address?.toJson(),
      };
}

class Address {
  String? id;
  String? organizationId;
  String? area;
  String? completeAddress;
  String? landmark;
  Location? location;
  bool? isDeleted;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Address({
    this.id,
    this.organizationId,
    this.area,
    this.completeAddress,
    this.landmark,
    this.location,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        id: json["_id"],
        organizationId: json["organization_id"],
        area: json["area"],
        completeAddress: json["complete_address"],
        landmark: json["landmark"],
        location: json["location"] == null
            ? null
            : Location.fromJson(json["location"]),
        isDeleted: json["is_deleted"],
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
        "organization_id": organizationId,
        "area": area,
        "complete_address": completeAddress,
        "landmark": landmark,
        "location": location?.toJson(),
        "is_deleted": isDeleted,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Location {
  String? type;
  List<double>? coordinates;

  Location({
    this.type,
    this.coordinates,
  });

  factory Location.fromJson(Map<String, dynamic> json) => Location(
        type: json["type"],
        coordinates: json["coordinates"] == null
            ? []
            : List<double>.from(json["coordinates"]!.map((x) => x?.toDouble())),
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "coordinates": coordinates == null
            ? []
            : List<dynamic>.from(coordinates!.map((x) => x)),
      };
}
