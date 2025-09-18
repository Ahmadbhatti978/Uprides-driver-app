// To parse this JSON data, do
//
//     final newDriverModel = newDriverModelFromJson(jsonString);

import 'dart:convert';

NewDriverModel newDriverModelFromJson(String str) =>
    NewDriverModel.fromJson(json.decode(str));

String newDriverModelToJson(NewDriverModel data) => json.encode(data.toJson());

class NewDriverModel {
  PreviousLocation? previousLocation;
  CurrentLocation? currentLocation;
  String? id;
  String? phone;
  bool? isEmailVerified;
  bool? isPhoneVerified;
  String? role;
  String? designation;
  String? status;
  bool? isBlocked;
  bool? isCompleted;
  bool? isActive;
  bool? isDeleted;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? email;
  String? firstName;
  String? fullName;
  String? lastName;
  String? profilePic;
  String? provider;
  String? username;
  String? driverType;
  String? deviceId;
  DateTime? lastLogin;
  String? fcmToken;
  String? rejectedReason;
  String? invitationId;
  String? organizationId;
  String? vehicleId;
  LastLocation? lastLocation;
  int? isAvailable;
  int? isOnline;
  DateTime? locationUpdateTime;
  String? appVersion;
  String? deviceType;
  String? currentRideId;
  DateTime? lastOnlineTime;
  double? profit;
  double? rating;
  double? ratingCount;
  double? wallet;

  NewDriverModel({
    this.previousLocation,
    this.currentLocation,
    this.id,
    this.phone,
    this.isEmailVerified,
    this.isPhoneVerified,
    this.role,
    this.designation,
    this.status,
    this.isBlocked,
    this.isCompleted,
    this.isActive,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.email,
    this.firstName,
    this.fullName,
    this.lastName,
    this.profilePic,
    this.provider,
    this.username,
    this.driverType,
    this.deviceId,
    this.lastLogin,
    this.fcmToken,
    this.rejectedReason,
    this.invitationId,
    this.organizationId,
    this.vehicleId,
    this.lastLocation,
    this.isAvailable,
    this.isOnline,
    this.locationUpdateTime,
    this.appVersion,
    this.deviceType,
    this.currentRideId,
    this.lastOnlineTime,
    this.profit,
    this.rating,
    this.ratingCount,
    this.wallet,
  });

  factory NewDriverModel.fromJson(Map<String, dynamic> json) => NewDriverModel(
        previousLocation: json["previous_location"] == null
            ? null
            : PreviousLocation.fromJson(json["previous_location"]),
        currentLocation: json["current_location"] == null
            ? null
            : CurrentLocation.fromJson(json["current_location"]),
        id: json["_id"],
        phone: json["phone"],
        isEmailVerified: json["is_email_verified"],
        isPhoneVerified: json["is_phone_verified"],
        role: json["role"],
        designation: json["designation"],
        status: json["status"],
        isBlocked: json["is_blocked"],
        isCompleted: json["is_completed"],
        isActive: json["is_active"],
        isDeleted: json["is_deleted"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        email: json["email"],
        firstName: json["first_name"],
        fullName: json["full_name"],
        lastName: json["last_name"],
        profilePic: json["profile_pic"],
        provider: json["provider"],
        username: json["username"],
        driverType: json["driver_type"],
        deviceId: json["device_id"],
        lastLogin: json["last_login"] == null
            ? null
            : DateTime.parse(json["last_login"]),
        fcmToken: json["fcm_token"],
        rejectedReason: json["rejected_reason"],
        invitationId: json["invitation_id"],
        organizationId: json["organization_id"],
        vehicleId: json["vehicle_id"],
        lastLocation: json["last_location"] == null
            ? null
            : LastLocation.fromJson(json["last_location"]),
        isAvailable: json["is_available"],
        isOnline: json["is_online"],
        locationUpdateTime: json["location_update_time"] == null
            ? null
            : DateTime.parse(json["location_update_time"]),
        appVersion: json["app_version"],
        deviceType: json["device_type"],
        currentRideId: json["current_ride_id"],
        lastOnlineTime: json["last_online_time"] == null
            ? null
            : DateTime.parse(json["last_online_time"]),
        profit: json["profit"]?.toDouble(),
        rating: json["rating"]?.toDouble(),
        ratingCount: json["rating_count"]?.toDouble(),
        wallet: json["wallet"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "previous_location": previousLocation?.toJson(),
        "current_location": currentLocation?.toJson(),
        "_id": id,
        "phone": phone,
        "is_email_verified": isEmailVerified,
        "is_phone_verified": isPhoneVerified,
        "role": role,
        "designation": designation,
        "status": status,
        "is_blocked": isBlocked,
        "is_completed": isCompleted,
        "is_active": isActive,
        "is_deleted": isDeleted,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "email": email,
        "first_name": firstName,
        "full_name": fullName,
        "last_name": lastName,
        "profile_pic": profilePic,
        "provider": provider,
        "username": username,
        "driver_type": driverType,
        "device_id": deviceId,
        "last_login": lastLogin?.toIso8601String(),
        "fcm_token": fcmToken,
        "rejected_reason": rejectedReason,
        "invitation_id": invitationId,
        "organization_id": organizationId,
        "vehicle_id": vehicleId,
        "last_location": lastLocation?.toJson(),
        "is_available": isAvailable,
        "is_online": isOnline,
        "location_update_time": locationUpdateTime?.toIso8601String(),
        "app_version": appVersion,
        "device_type": deviceType,
        "current_ride_id": currentRideId,
        "last_online_time": lastOnlineTime,
        "profit": profit,
        "rating": rating,
        "rating_count": ratingCount,
        "wallet": wallet,
      };
}

class CurrentLocation {
  String? type;
  List<double?>? coordinates;

  CurrentLocation({
    this.type,
    this.coordinates,
  });

  factory CurrentLocation.fromJson(Map<String, dynamic> json) =>
      CurrentLocation(
        type: json["type"],
        coordinates: json["coordinates"] == null
            ? []
            : List<double?>.from(
                json["coordinates"]!.map((x) => x?.toDouble())),
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "coordinates": coordinates == null
            ? []
            : List<double>.from(coordinates!.map((x) => x)),
      };
}

class LastLocation {
  List<dynamic>? coordinates;

  LastLocation({
    this.coordinates,
  });

  factory LastLocation.fromJson(Map<String, dynamic> json) => LastLocation(
        coordinates: json["coordinates"] == null
            ? []
            : List<dynamic>.from(json["coordinates"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "coordinates": coordinates == null
            ? []
            : List<dynamic>.from(coordinates!.map((x) => x)),
      };
}

class PreviousLocation {
  String? type;
  List<double>? coordinates;

  PreviousLocation({
    this.type,
    this.coordinates,
  });

  factory PreviousLocation.fromJson(Map<String, dynamic> json) =>
      PreviousLocation(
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
