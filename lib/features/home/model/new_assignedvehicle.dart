// To parse this JSON data, do
//
//     final newAssignedVehicle = newAssignedVehicleFromJson(jsonString);

import 'dart:convert';

NewAssignedVehicle newAssignedVehicleFromJson(String str) =>
    NewAssignedVehicle.fromJson(json.decode(str));

String newAssignedVehicleToJson(NewAssignedVehicle data) =>
    json.encode(data.toJson());

class NewAssignedVehicle {
  AssignmentDetails? assignmentDetails;
  OrganizationDetails? organizationDetails;

  NewAssignedVehicle({
    this.assignmentDetails,
    this.organizationDetails,
  });

  factory NewAssignedVehicle.fromJson(Map<String, dynamic> json) =>
      NewAssignedVehicle(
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
  String? organizationId;
  VehicleId? vehicleId;
  String? driverId;
  DateTime? startTime;
  DateTime? endTime;
  bool? isActive;
  bool? isDeleted;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  AssignmentDetails({
    this.id,
    this.organizationId,
    this.vehicleId,
    this.driverId,
    this.startTime,
    this.endTime,
    this.isActive,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory AssignmentDetails.fromJson(Map<String, dynamic> json) =>
      AssignmentDetails(
        id: json["_id"],
        organizationId: json["organization_id"],
        vehicleId: json["vehicle_id"] == null
            ? null
            : VehicleId.fromJson(json["vehicle_id"]),
        driverId: json["driver_id"],
        startTime: json["start_time"] == null
            ? null
            : DateTime.parse(json["start_time"]),
        endTime:
            json["end_time"] == null ? null : DateTime.parse(json["end_time"]),
        isActive: json["is_active"],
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
        "vehicle_id": vehicleId?.toJson(),
        "driver_id": driverId,
        "start_time": startTime?.toIso8601String(),
        "end_time": endTime?.toIso8601String(),
        "is_active": isActive,
        "is_deleted": isDeleted,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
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
  String? vehicleModel;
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

  VehicleId({
    this.id,
    this.organizationId,
    this.registrationNumber,
    this.vin,
    this.vehicleType,
    this.brandName,
    this.seats,
    this.vehicleImage,
    this.vehicleModel,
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
        vehicleModel: json["vehicle_model"],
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
        "vehicle_model": vehicleModel,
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
      };
}

class OrganizationDetails {
  String? id;
  String? name;
  String? email;
  String? country;
  Address? address;

  OrganizationDetails({
    this.id,
    this.name,
    this.email,
    this.country,
    this.address,
  });

  factory OrganizationDetails.fromJson(Map<String, dynamic> json) =>
      OrganizationDetails(
        id: json["_id"],
        name: json["name"],
        email: json["email"],
        country: json["country"],
        address:
            json["address"] == null ? null : Address.fromJson(json["address"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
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
