// To parse this JSON data, do
//
//     final driverModel = driverModelFromJson(jsonString);

import 'dart:convert';

DriverModel driverModelFromJson(String str) =>
    DriverModel.fromJson(json.decode(str));

String driverModelToJson(DriverModel data) => json.encode(data.toJson());

class DriverModel {
  Documents? documents;
  String? id;
  String? phoneNumber;
  bool? phoneVerified;
  String? email;
  bool? emailVerified;
  String? fullName;
  String? profilePhoto;
  dynamic vehicleId;
  List<dynamic>? currentRides;
  CurrentLocation? currentLocation;
  int? radius;
  List<dynamic>? completedRides;
  String? fcmToken;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? token;

  DriverModel({
    this.documents,
    this.id,
    this.phoneNumber,
    this.phoneVerified,
    this.email,
    this.emailVerified,
    this.fullName,
    this.profilePhoto,
    this.vehicleId,
    this.currentRides,
    this.currentLocation,
    this.radius,
    this.completedRides,
    this.fcmToken,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.token,
  });

  factory DriverModel.fromJson(Map<String, dynamic> json) => DriverModel(
        documents: json["documents"] == null
            ? null
            : Documents.fromJson(json["documents"]),
        id: json["_id"],
        phoneNumber: json["phone_number"],
        phoneVerified: json["phone_verified"],
        email: json["email"],
        emailVerified: json["email_verified"],
        fullName: json["full_name"],
        profilePhoto: json["profile_photo"],
        vehicleId: json["vehicle_id"],
        currentRides: json["current_rides"] == null
            ? []
            : List<dynamic>.from(json["current_rides"]!.map((x) => x)),
        currentLocation: json["current_location"] == null
            ? null
            : CurrentLocation.fromJson(json["current_location"]),
        radius: json["radius"],
        completedRides: json["completed_rides"] == null
            ? []
            : List<dynamic>.from(json["completed_rides"]!.map((x) => x)),
        fcmToken: json["fcm_token"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        token: json["token"],
      );

  Map<String, dynamic> toJson() => {
        "documents": documents?.toJson(),
        "_id": id,
        "phone_number": phoneNumber,
        "phone_verified": phoneVerified,
        "email": email,
        "email_verified": emailVerified,
        "full_name": fullName,
        "profile_photo": profilePhoto,
        "vehicle_id": vehicleId,
        "current_rides": currentRides == null
            ? []
            : List<dynamic>.from(currentRides!.map((x) => x)),
        "current_location": currentLocation?.toJson(),
        "radius": radius,
        "completed_rides": completedRides == null
            ? []
            : List<dynamic>.from(completedRides!.map((x) => x)),
        "fcm_token": fcmToken,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "token": token,
      };
}

class CurrentLocation {
  String? type;
  List<int>? coordinates;
  String? id;

  CurrentLocation({
    this.type,
    this.coordinates,
    this.id,
  });

  factory CurrentLocation.fromJson(Map<String, dynamic> json) =>
      CurrentLocation(
        type: json["type"],
        coordinates: json["coordinates"] == null
            ? []
            : List<int>.from(json["coordinates"]!.map((x) => x)),
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "coordinates": coordinates == null
            ? []
            : List<dynamic>.from(coordinates!.map((x) => x)),
        "_id": id,
      };
}

class Documents {
  CriminalRecords? tevdCertificate;
  License? license;
  ProofOfIdentity? proofOfIdentity;
  CriminalRecords? criminalRecords;

  Documents({
    this.tevdCertificate,
    this.license,
    this.proofOfIdentity,
    this.criminalRecords,
  });

  factory Documents.fromJson(Map<String, dynamic> json) => Documents(
        tevdCertificate: json["tevd_certificate"] == null
            ? null
            : CriminalRecords.fromJson(json["tevd_certificate"]),
        license:
            json["license"] == null ? null : License.fromJson(json["license"]),
        proofOfIdentity: json["proof_of_identity"] == null
            ? null
            : ProofOfIdentity.fromJson(json["proof_of_identity"]),
        criminalRecords: json["criminal_records"] == null
            ? null
            : CriminalRecords.fromJson(json["criminal_records"]),
      );

  Map<String, dynamic> toJson() => {
        "tevd_certificate": tevdCertificate?.toJson(),
        "license": license?.toJson(),
        "proof_of_identity": proofOfIdentity?.toJson(),
        "criminal_records": criminalRecords?.toJson(),
      };
}

class CriminalRecords {
  String? id;
  String? name;
  String? url;
  String? status;
  dynamic remarks;
  DateTime? validUntil;
  String? type;
  CriminalRecordsAttributes? attributes;
  int? v;

  CriminalRecords({
    this.id,
    this.name,
    this.url,
    this.status,
    this.remarks,
    this.validUntil,
    this.type,
    this.attributes,
    this.v,
  });

  factory CriminalRecords.fromJson(Map<String, dynamic> json) =>
      CriminalRecords(
        id: json["_id"],
        name: json["name"],
        url: json["url"],
        status: json["status"],
        remarks: json["remarks"],
        validUntil: json["valid_until"] == null
            ? null
            : DateTime.parse(json["valid_until"]),
        type: json["type"],
        attributes: json["attributes"] == null
            ? null
            : CriminalRecordsAttributes.fromJson(json["attributes"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "url": url,
        "status": status,
        "remarks": remarks,
        "valid_until": validUntil?.toIso8601String(),
        "type": type,
        "attributes": attributes?.toJson(),
        "__v": v,
      };
}

class CriminalRecordsAttributes {
  DateTime? criminalRecordDocExpiry;

  CriminalRecordsAttributes({
    this.criminalRecordDocExpiry,
  });

  factory CriminalRecordsAttributes.fromJson(Map<String, dynamic> json) =>
      CriminalRecordsAttributes(
        criminalRecordDocExpiry: json["criminal_record_doc_expiry"] == null
            ? null
            : DateTime.parse(json["criminal_record_doc_expiry"]),
      );

  Map<String, dynamic> toJson() => {
        "criminal_record_doc_expiry":
            criminalRecordDocExpiry?.toIso8601String(),
      };
}

class License {
  String? id;
  String? name;
  String? url;
  String? status;
  dynamic remarks;
  DateTime? validUntil;
  String? type;
  LicenseAttributes? attributes;
  int? v;

  License({
    this.id,
    this.name,
    this.url,
    this.status,
    this.remarks,
    this.validUntil,
    this.type,
    this.attributes,
    this.v,
  });

  factory License.fromJson(Map<String, dynamic> json) => License(
        id: json["_id"],
        name: json["name"],
        url: json["url"],
        status: json["status"],
        remarks: json["remarks"],
        validUntil: json["valid_until"] == null
            ? null
            : DateTime.parse(json["valid_until"]),
        type: json["type"],
        attributes: json["attributes"] == null
            ? null
            : LicenseAttributes.fromJson(json["attributes"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "url": url,
        "status": status,
        "remarks": remarks,
        "valid_until": validUntil?.toIso8601String(),
        "type": type,
        "attributes": attributes?.toJson(),
        "__v": v,
      };
}

class LicenseAttributes {
  DateTime? licenseExpiry;
  String? licenseNumber;

  LicenseAttributes({
    this.licenseExpiry,
    this.licenseNumber,
  });

  factory LicenseAttributes.fromJson(Map<String, dynamic> json) =>
      LicenseAttributes(
        licenseExpiry: json["license_expiry"] == null
            ? null
            : DateTime.parse(json["license_expiry"]),
        licenseNumber: json["license_number"],
      );

  Map<String, dynamic> toJson() => {
        "license_expiry": licenseExpiry?.toIso8601String(),
        "license_number": licenseNumber,
      };
}

class ProofOfIdentity {
  String? id;
  String? name;
  String? url;
  String? status;
  dynamic remarks;
  DateTime? validUntil;
  String? type;
  ProofOfIdentityAttributes? attributes;
  int? v;

  ProofOfIdentity({
    this.id,
    this.name,
    this.url,
    this.status,
    this.remarks,
    this.validUntil,
    this.type,
    this.attributes,
    this.v,
  });

  factory ProofOfIdentity.fromJson(Map<String, dynamic> json) =>
      ProofOfIdentity(
        id: json["_id"],
        name: json["name"],
        url: json["url"],
        status: json["status"],
        remarks: json["remarks"],
        validUntil: json["valid_until"] == null
            ? null
            : DateTime.parse(json["valid_until"]),
        type: json["type"],
        attributes: json["attributes"] == null
            ? null
            : ProofOfIdentityAttributes.fromJson(json["attributes"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "url": url,
        "status": status,
        "remarks": remarks,
        "valid_until": validUntil?.toIso8601String(),
        "type": type,
        "attributes": attributes?.toJson(),
        "__v": v,
      };
}

class ProofOfIdentityAttributes {
  String? proofOfIdentityDocType;

  ProofOfIdentityAttributes({
    this.proofOfIdentityDocType,
  });

  factory ProofOfIdentityAttributes.fromJson(Map<String, dynamic> json) =>
      ProofOfIdentityAttributes(
        proofOfIdentityDocType: json["proof_of_identity_doc_type"],
      );

  Map<String, dynamic> toJson() => {
        "proof_of_identity_doc_type": proofOfIdentityDocType,
      };
}
