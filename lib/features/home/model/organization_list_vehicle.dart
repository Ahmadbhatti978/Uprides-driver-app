// To parse this JSON data, do
//
//     final organizationVehicleList = organizationVehicleListFromJson(jsonString);

import 'dart:convert';

OrganizationVehicleListModel organizationVehicleListFromJson(String str) =>
    OrganizationVehicleListModel.fromJson(json.decode(str));

String organizationVehicleListToJson(OrganizationVehicleListModel data) =>
    json.encode(data.toJson());

class OrganizationVehicleListModel {
  bool? success;
  String? message;
  Vehicles? vehicles;

  OrganizationVehicleListModel({
    this.success,
    this.message,
    this.vehicles,
  });

  factory OrganizationVehicleListModel.fromJson(Map<String, dynamic> json) =>
      OrganizationVehicleListModel(
        success: json["success"],
        message: json["message"],
        vehicles: json["vehicles"] == null
            ? null
            : Vehicles.fromJson(json["vehicles"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "vehicles": vehicles?.toJson(),
      };
}

class Vehicles {
  List<Result>? results;
  int? page;
  int? limit;
  int? totalResults;
  int? totalPages;
  bool? isNextPage;
  bool? isPreviousPage;

  Vehicles({
    this.results,
    this.page,
    this.limit,
    this.totalResults,
    this.totalPages,
    this.isNextPage,
    this.isPreviousPage,
  });

  factory Vehicles.fromJson(Map<String, dynamic> json) => Vehicles(
        results: json["results"] == null
            ? []
            : List<Result>.from(
                json["results"]!.map((x) => Result.fromJson(x))),
        page: json["page"],
        limit: json["limit"],
        totalResults: json["totalResults"],
        totalPages: json["totalPages"],
        isNextPage: json["isNextPage"],
        isPreviousPage: json["isPreviousPage"],
      );

  Map<String, dynamic> toJson() => {
        "results": results == null
            ? []
            : List<dynamic>.from(results!.map((x) => x.toJson())),
        "page": page,
        "limit": limit,
        "totalResults": totalResults,
        "totalPages": totalPages,
        "isNextPage": isNextPage,
        "isPreviousPage": isPreviousPage,
      };
}

class Result {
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
  String? modelYear;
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
  bool? assigned;
  dynamic driverId;
  int? verifiedDocuments;
  int? pendingDocuments;
  int? rejectedDocuments;
  int? totalDocuments;
  int? unverifiedDocuments;
  VehicleImages? vehicleImages;

  Result({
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
    this.modelYear,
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
    this.assigned,
    this.driverId,
    this.verifiedDocuments,
    this.pendingDocuments,
    this.rejectedDocuments,
    this.totalDocuments,
    this.unverifiedDocuments,
    this.vehicleImages,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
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
        modelYear:
            json["model_year"] != null ? json["model_year"].toString() : '',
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
        assigned: json["assigned"],
        driverId: json["driver_id"],
        verifiedDocuments: json["verified_documents"],
        pendingDocuments: json["pending_documents"],
        rejectedDocuments: json["rejected_documents"],
        totalDocuments: json["total_documents"],
        unverifiedDocuments: json["unverified_documents"],
        vehicleImages: json["vehicle_images"] == null
            ? null
            : VehicleImages.fromJson(json["vehicle_images"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "organization_id": organizationIdValues.reverse[organizationId],
        "registration_number": registrationNumber,
        "vin": vin,
        "vehicle_type": vehicleType,
        "brand_name": brandName,
        "seats": seats,
        "vehicle_image": vehicleImage,
        "vehicle_model": vehicleModel,
        "color": color,
        "vehicle_id": vehicleIdValues.reverse[vehicleId],
        "status": statusValues.reverse[status],
        "model_year": modelYear,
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
        "assigned": assigned,
        "driver_id": driverId,
        "verified_documents": verifiedDocuments,
        "pending_documents": pendingDocuments,
        "rejected_documents": rejectedDocuments,
        "total_documents": totalDocuments,
        "unverified_documents": unverifiedDocuments,
        "vehicle_images": vehicleImages?.toJson(),
      };
}

enum OrganizationId { THE_6793_BCFDB48_EF8621_F709_DA6 }

final organizationIdValues = EnumValues({
  "6793bcfdb48ef8621f709da6": OrganizationId.THE_6793_BCFDB48_EF8621_F709_DA6
});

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

enum Status { APPROVED, NEW_REQUEST }

final statusValues = EnumValues(
    {"APPROVED": Status.APPROVED, "NEW-REQUEST": Status.NEW_REQUEST});

enum VehicleId { EMPTY, VEH123456 }

final vehicleIdValues =
    EnumValues({"": VehicleId.EMPTY, "VEH123456": VehicleId.VEH123456});

class VehicleImages {
  String? front;
  String? back;
  String? side;

  VehicleImages({
    this.front,
    this.back,
    this.side,
  });

  factory VehicleImages.fromJson(Map<String, dynamic> json) => VehicleImages(
        front: json["FRONT"],
        back: json["BACK"],
        side: json["SIDE"],
      );

  Map<String, dynamic> toJson() => {
        "FRONT": front,
        "BACK": back,
        "SIDE": side,
      };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
