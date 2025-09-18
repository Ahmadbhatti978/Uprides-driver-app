// To parse this JSON data, do
//
//     final specificListingVehicleDetail = specificListingVehicleDetailFromJson(jsonString);

import 'dart:convert';

SpecificListingVehicleDetail specificListingVehicleDetailFromJson(String str) =>
    SpecificListingVehicleDetail.fromJson(json.decode(str));

String specificListingVehicleDetailToJson(SpecificListingVehicleDetail data) =>
    json.encode(data.toJson());

class SpecificListingVehicleDetail {
  VehicleListing? vehicleListing;
  OrganizationDetails? organizationDetails;

  SpecificListingVehicleDetail({
    this.vehicleListing,
    this.organizationDetails,
  });

  factory SpecificListingVehicleDetail.fromJson(Map<String, dynamic> json) =>
      SpecificListingVehicleDetail(
        vehicleListing: json["vehicle_listing"] == null
            ? null
            : VehicleListing.fromJson(json["vehicle_listing"]),
        organizationDetails: json["organization_details"] == null
            ? null
            : OrganizationDetails.fromJson(json["organization_details"]),
      );

  Map<String, dynamic> toJson() => {
        "vehicle_listing": vehicleListing?.toJson(),
        "organization_details": organizationDetails?.toJson(),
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

class VehicleListing {
  String? id;
  String? organizationId;
  VehicleId? vehicleId;
  String? fuelType;
  String? paymentModel;
  int? rentalAmountWeekly;
  int? profitShareRate;
  int? refundableDeposit;
  String? otherDriverCosts;
  String? otherBenefits;
  String? otherRequirements;
  String? termsAndConditions;
  bool? allTimeAccess;
  VehicleImages? vehicleImages;
  String? status;
  List<Benefit>? benefits;
  List<DriverRequirement>? driverRequirements;
  bool? isDeleted;
  int? v;
  DateTime? createdAt;
  DateTime? updatedAt;

  VehicleListing({
    this.id,
    this.organizationId,
    this.vehicleId,
    this.fuelType,
    this.paymentModel,
    this.rentalAmountWeekly,
    this.profitShareRate,
    this.refundableDeposit,
    this.otherDriverCosts,
    this.otherBenefits,
    this.otherRequirements,
    this.termsAndConditions,
    this.allTimeAccess,
    this.vehicleImages,
    this.status,
    this.benefits,
    this.driverRequirements,
    this.isDeleted,
    this.v,
    this.createdAt,
    this.updatedAt,
  });

  factory VehicleListing.fromJson(Map<String, dynamic> json) => VehicleListing(
        id: json["_id"],
        organizationId: json["organization_id"],
        vehicleId: json["vehicle_id"] == null
            ? null
            : VehicleId.fromJson(json["vehicle_id"]),
        fuelType: json["fuel_type"],
        paymentModel: json["payment_model"],
        rentalAmountWeekly: json["rental_amount_weekly"],
        profitShareRate: json["profit_share_rate"],
        refundableDeposit: json["refundable_deposit"],
        otherDriverCosts: json["other_driver_costs"],
        otherBenefits: json["other_benefits"],
        otherRequirements: json["other_requirements"],
        termsAndConditions: json["terms_and_conditions"],
        allTimeAccess: json["all_time_access"],
        vehicleImages: json["vehicle_images"] == null
            ? null
            : VehicleImages.fromJson(json["vehicle_images"]),
        status: json["status"],
        benefits: json["benefits"] == null
            ? []
            : List<Benefit>.from(
                json["benefits"]!.map((x) => Benefit.fromJson(x))),
        driverRequirements: json["driver_requirements"] == null
            ? []
            : List<DriverRequirement>.from(json["driver_requirements"]!
                .map((x) => DriverRequirement.fromJson(x))),
        isDeleted: json["is_deleted"],
        v: json["__v"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "organization_id": organizationId,
        "vehicle_id": vehicleId?.toJson(),
        "fuel_type": fuelType,
        "payment_model": paymentModel,
        "rental_amount_weekly": rentalAmountWeekly,
        "profit_share_rate": profitShareRate,
        "refundable_deposit": refundableDeposit,
        "other_driver_costs": otherDriverCosts,
        "other_benefits": otherBenefits,
        "other_requirements": otherRequirements,
        "terms_and_conditions": termsAndConditions,
        "all_time_access": allTimeAccess,
        "vehicle_images": vehicleImages?.toJson(),
        "status": status,
        "benefits": benefits == null
            ? []
            : List<dynamic>.from(benefits!.map((x) => x.toJson())),
        "driver_requirements": driverRequirements == null
            ? []
            : List<dynamic>.from(driverRequirements!.map((x) => x.toJson())),
        "is_deleted": isDeleted,
        "__v": v,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}

class VehicleImages {
  String? front;
  String? back;
  String? side;
  String? interior;
  String? backSeat;
  String? trunk;

  VehicleImages({
    this.front,
    this.back,
    this.side,
    this.interior,
    this.backSeat,
    this.trunk,
  });

  factory VehicleImages.fromJson(Map<String, dynamic> json) => VehicleImages(
        front: json["FRONT"],
        back: json["BACK"],
        side: json["SIDE"],
        interior: json["INTERIOR"],
        backSeat: json["BACK_SEAT"],
        trunk: json["TRUNK"],
      );

  Map<String, dynamic> toJson() => {
        "FRONT": front,
        "BACK": back,
        "SIDE": side,
        "INTERIOR": interior,
        "BACK_SEAT": backSeat,
        "TRUNK": trunk,
      };
}

class Benefit {
  String? id;
  String? benefit;

  Benefit({
    this.id,
    this.benefit,
  });

  factory Benefit.fromJson(Map<String, dynamic> json) => Benefit(
        id: json["_id"],
        benefit: json["benefit"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "benefit": benefit,
      };
}

class DriverRequirement {
  String? id;
  String? requirement;

  DriverRequirement({
    this.id,
    this.requirement,
  });

  factory DriverRequirement.fromJson(Map<String, dynamic> json) =>
      DriverRequirement(
        id: json["_id"],
        requirement: json["requirement"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "requirement": requirement,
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
