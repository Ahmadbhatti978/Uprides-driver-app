// To parse this JSON data, do
//
//     final splashSettingsModel = splashSettingsModelFromJson(jsonString);

import 'dart:convert';

SplashSettingsModel splashSettingsModelFromJson(String str) =>
    SplashSettingsModel.fromJson(json.decode(str));

String splashSettingsModelToJson(SplashSettingsModel data) =>
    json.encode(data.toJson());

class SplashSettingsModel {
  bool? success;
  String? message;
  Data? data;

  SplashSettingsModel({
    this.success,
    this.message,
    this.data,
  });

  factory SplashSettingsModel.fromJson(Map<String, dynamic> json) =>
      SplashSettingsModel(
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
  Settings? settings;
  ProviderDetails? providerDetails;
  String? rideId;
  RideDetails? rideDetails;

  Data({
    this.settings,
    this.providerDetails,
    this.rideId,
    this.rideDetails,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        settings: json["settings"] == null
            ? null
            : Settings.fromJson(json["settings"]),
        providerDetails: json["provider_details"] == null
            ? null
            : ProviderDetails.fromJson(json["provider_details"]),
        rideId: json["ride_id"],
        rideDetails: json["ride_details"] == null
            ? null
            : RideDetails.fromJson(json["ride_details"]),
      );

  Map<String, dynamic> toJson() => {
        "settings": settings?.toJson(),
        "provider_details": providerDetails?.toJson(),
        "ride_id": rideId,
        "ride_details": rideDetails?.toJson(),
      };
}

class ProviderDetails {
  CurrentLocation? previousLocation;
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
  String? currentRideId;
  String? appVersion;
  String? deviceType;

  ProviderDetails({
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
    this.currentRideId,
    this.appVersion,
    this.deviceType,
  });

  factory ProviderDetails.fromJson(Map<String, dynamic> json) =>
      ProviderDetails(
        previousLocation: json["previous_location"] == null
            ? null
            : CurrentLocation.fromJson(json["previous_location"]),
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
        currentRideId: json["current_ride_id"],
        appVersion: json["app_version"],
        deviceType: json["device_type"],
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
        "current_ride_id": currentRideId,
        "app_version": appVersion,
        "device_type": deviceType,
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
            : List<double?>.from(coordinates!.map((x) => x)),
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

class RideDetails {
  RideRequest? rideRequest;
  Ride? ride;

  RideDetails({
    this.rideRequest,
    this.ride,
  });

  factory RideDetails.fromJson(Map<String, dynamic> json) => RideDetails(
        rideRequest: json["ride_request"] == null
            ? null
            : RideRequest.fromJson(json["ride_request"]),
        ride: json["ride"] == null ? null : Ride.fromJson(json["ride"]),
      );

  Map<String, dynamic> toJson() => {
        "ride_request": rideRequest?.toJson(),
        "ride": ride?.toJson(),
      };
}

class Ride {
  String? id;
  String? countryId;
  String? cityId;
  String? zoneId;
  String? organizationId;
  String? vehicleId;
  String? customerId;
  String? customerRiderId;
  String? driverId;
  String? rideTypeId;
  String? rideRequestId;
  String? ridePaymentRequestId;
  String? conversationId;
  String? paymentIntentId;
  String? paymentMethodId;
  String? customerStripeId;
  String? driverPolyline;
  String? quotedFareId;
  int? capturedAmount;
  String? scheduledAt;
  DateTime? arrivedAt;
  String? onrouteAt;
  DateTime? acceptedAt;
  String? rejectedAt;
  String? cancelledAt;
  String? startedAt;
  String? completedAt;
  String? status;
  String? rideService;
  String? cancelledReason;
  String? rejectedReason;
  bool? isDeleted;
  ErInfo? customerInfo;
  ErInfo? driverInfo;
  VehicleInfo? vehicleInfo;

  Ride({
    this.id,
    this.countryId,
    this.cityId,
    this.zoneId,
    this.organizationId,
    this.vehicleId,
    this.customerId,
    this.customerRiderId,
    this.driverId,
    this.rideTypeId,
    this.rideRequestId,
    this.ridePaymentRequestId,
    this.conversationId,
    this.paymentIntentId,
    this.paymentMethodId,
    this.customerStripeId,
    this.driverPolyline,
    this.quotedFareId,
    this.capturedAmount,
    this.scheduledAt,
    this.arrivedAt,
    this.onrouteAt,
    this.acceptedAt,
    this.rejectedAt,
    this.cancelledAt,
    this.startedAt,
    this.completedAt,
    this.status,
    this.rideService,
    this.cancelledReason,
    this.rejectedReason,
    this.isDeleted,
    this.customerInfo,
    this.driverInfo,
    this.vehicleInfo,
  });

  factory Ride.fromJson(Map<String, dynamic> json) => Ride(
        id: json["id"],
        countryId: json["country_id"],
        cityId: json["city_id"],
        zoneId: json["zone_id"],
        organizationId: json["organization_id"],
        vehicleId: json["vehicle_id"],
        customerId: json["customer_id"],
        customerRiderId: json["customer_rider_id"],
        driverId: json["driver_id"],
        rideTypeId: json["ride_type_id"],
        rideRequestId: json["ride_request_id"],
        ridePaymentRequestId: json["ride_payment_request_id"],
        conversationId: json["conversation_id"],
        paymentIntentId: json["payment_intent_id"],
        paymentMethodId: json["payment_method_id"],
        customerStripeId: json["customer_stripe_id"],
        driverPolyline: json["driver_polyline"],
        quotedFareId: json["quoted_fare_id"],
        capturedAmount: json["captured_amount"],
        scheduledAt: json["scheduled_at"],
        arrivedAt: json["arrived_at"] == null
            ? null
            : DateTime.parse(json["arrived_at"]),
        onrouteAt: json["onroute_at"],
        acceptedAt: json["accepted_at"] == null
            ? null
            : DateTime.parse(json["accepted_at"]),
        rejectedAt: json["rejected_at"],
        cancelledAt: json["cancelled_at"],
        startedAt: json["started_at"],
        completedAt: json["completed_at"],
        status: json["status"],
        rideService: json["ride_service"],
        cancelledReason: json["cancelled_reason"],
        rejectedReason: json["rejected_reason"],
        isDeleted: json["is_deleted"],
        customerInfo: json["customer_info"] == null
            ? null
            : ErInfo.fromJson(json["customer_info"]),
        driverInfo: json["driver_info"] == null
            ? null
            : ErInfo.fromJson(json["driver_info"]),
        vehicleInfo: json["vehicle_info"] == null
            ? null
            : VehicleInfo.fromJson(json["vehicle_info"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "country_id": countryId,
        "city_id": cityId,
        "zone_id": zoneId,
        "organization_id": organizationId,
        "vehicle_id": vehicleId,
        "customer_id": customerId,
        "customer_rider_id": customerRiderId,
        "driver_id": driverId,
        "ride_type_id": rideTypeId,
        "ride_request_id": rideRequestId,
        "ride_payment_request_id": ridePaymentRequestId,
        "conversation_id": conversationId,
        "payment_intent_id": paymentIntentId,
        "payment_method_id": paymentMethodId,
        "customer_stripe_id": customerStripeId,
        "driver_polyline": driverPolyline,
        "quoted_fare_id": quotedFareId,
        "captured_amount": capturedAmount,
        "scheduled_at": scheduledAt,
        "arrived_at": arrivedAt?.toIso8601String(),
        "onroute_at": onrouteAt,
        "accepted_at": acceptedAt?.toIso8601String(),
        "rejected_at": rejectedAt,
        "cancelled_at": cancelledAt,
        "started_at": startedAt,
        "completed_at": completedAt,
        "status": status,
        "ride_service": rideService,
        "cancelled_reason": cancelledReason,
        "rejected_reason": rejectedReason,
        "is_deleted": isDeleted,
        "customer_info": customerInfo?.toJson(),
        "driver_info": driverInfo?.toJson(),
        "vehicle_info": vehicleInfo?.toJson(),
      };
}

class ErInfo {
  String? id;
  String? fullName;
  String? email;
  String? phone;
  String? username;

  ErInfo({
    this.id,
    this.fullName,
    this.email,
    this.phone,
    this.username,
  });

  factory ErInfo.fromJson(Map<String, dynamic> json) => ErInfo(
        id: json["id"],
        fullName: json["full_name"],
        email: json["email"],
        phone: json["phone"],
        username: json["username"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "full_name": fullName,
        "email": email,
        "phone": phone,
        "username": username,
      };
}

class VehicleInfo {
  String? id;
  String? vin;
  String? registrationNumber;

  VehicleInfo({
    this.id,
    this.vin,
    this.registrationNumber,
  });

  factory VehicleInfo.fromJson(Map<String, dynamic> json) => VehicleInfo(
        id: json["id"],
        vin: json["vin"],
        registrationNumber: json["registration_number"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "vin": vin,
        "registration_number": registrationNumber,
      };
}

class RideRequest {
  String? id;
  String? countryId;
  String? cityId;
  String? zoneId;
  String? customerId;
  String? customerRiderId;
  String? pickupAddress;
  String? dropoffAddress;
  List<CurrentLocation>? stops;
  List<OptimizedStop>? optimizedStops;
  String? bookedFor;
  String? accessiblity;
  String? type;
  String? initialPolyline;
  int? distanceInMeters;
  int? totalEta;
  List<StopsEta>? stopsEta;
  String? scheduledAt;
  bool? isDeleted;
  CurrentLocation? pickupLocation;
  CurrentLocation? dropoffLocation;
  int? timeLeftToRespond;

  RideRequest({
    this.id,
    this.countryId,
    this.cityId,
    this.zoneId,
    this.customerId,
    this.customerRiderId,
    this.pickupAddress,
    this.dropoffAddress,
    this.stops,
    this.optimizedStops,
    this.bookedFor,
    this.accessiblity,
    this.type,
    this.initialPolyline,
    this.distanceInMeters,
    this.totalEta,
    this.stopsEta,
    this.scheduledAt,
    this.isDeleted,
    this.pickupLocation,
    this.dropoffLocation,
    this.timeLeftToRespond,
  });

  factory RideRequest.fromJson(Map<String, dynamic> json) => RideRequest(
        id: json["id"],
        countryId: json["country_id"],
        cityId: json["city_id"],
        zoneId: json["zone_id"],
        customerId: json["customer_id"],
        customerRiderId: json["customer_rider_id"],
        pickupAddress: json["pickup_address"],
        dropoffAddress: json["dropoff_address"],
        stops: json["stops"] == null
            ? []
            : List<CurrentLocation>.from(
                json["stops"]!.map((x) => CurrentLocation.fromJson(x))),
        optimizedStops: json["optimized_stops"] == null
            ? []
            : List<OptimizedStop>.from(
                json["optimized_stops"]!.map((x) => OptimizedStop.fromJson(x))),
        bookedFor: json["booked_for"],
        accessiblity: json["accessiblity"],
        type: json["type"],
        initialPolyline: json["initial_polyline"],
        distanceInMeters: json["distance_in_meters"],
        totalEta: json["total_eta"],
        stopsEta: json["stops_eta"] == null
            ? []
            : List<StopsEta>.from(
                json["stops_eta"]!.map((x) => StopsEta.fromJson(x))),
        scheduledAt: json["scheduled_at"],
        isDeleted: json["is_deleted"],
        pickupLocation: json["pickup_location"] == null
            ? null
            : CurrentLocation.fromJson(json["pickup_location"]),
        dropoffLocation: json["dropoff_location"] == null
            ? null
            : CurrentLocation.fromJson(json["dropoff_location"]),
        timeLeftToRespond: json["time_left_to_respond"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "country_id": countryId,
        "city_id": cityId,
        "zone_id": zoneId,
        "customer_id": customerId,
        "customer_rider_id": customerRiderId,
        "pickup_address": pickupAddress,
        "dropoff_address": dropoffAddress,
        "stops": stops == null
            ? []
            : List<dynamic>.from(stops!.map((x) => x.toJson())),
        "optimized_stops": optimizedStops == null
            ? []
            : List<dynamic>.from(optimizedStops!.map((x) => x.toJson())),
        "booked_for": bookedFor,
        "accessiblity": accessiblity,
        "type": type,
        "initial_polyline": initialPolyline,
        "distance_in_meters": distanceInMeters,
        "total_eta": totalEta,
        "stops_eta": stopsEta == null
            ? []
            : List<dynamic>.from(stopsEta!.map((x) => x.toJson())),
        "scheduled_at": scheduledAt,
        "is_deleted": isDeleted,
        "pickup_location": pickupLocation?.toJson(),
        "dropoff_location": dropoffLocation?.toJson(),
        "time_left_to_respond": timeLeftToRespond,
      };
}

class OptimizedStop {
  int? order;
  String? address;
  Location? location;

  OptimizedStop({
    this.order,
    this.address,
    this.location,
  });

  factory OptimizedStop.fromJson(Map<String, dynamic> json) => OptimizedStop(
        order: json["order"],
        address: json["address"],
        location: json["location"] == null
            ? null
            : Location.fromJson(json["location"]),
      );

  Map<String, dynamic> toJson() => {
        "order": order,
        "address": address,
        "location": location?.toJson(),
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

class StopsEta {
  int? etaSeconds;
  Location? stop;

  StopsEta({
    this.etaSeconds,
    this.stop,
  });

  factory StopsEta.fromJson(Map<String, dynamic> json) => StopsEta(
        etaSeconds: json["eta_seconds"],
        stop: json["stop"] == null ? null : Location.fromJson(json["stop"]),
      );

  Map<String, dynamic> toJson() => {
        "eta_seconds": etaSeconds,
        "stop": stop?.toJson(),
      };
}

class Settings {
  String? adminCountry;
  String? adminCurrencyCode;
  String? adminCurrency;
  String? adminTimezone;
  String? displayDateTimezone;
  String? adminPhoneNumber;
  String? adminEmail;
  String? defaultMapLoadLatitude;
  String? defaultMapLoadLongitude;
  int? driverTimeoutInSeconds;
  int? defaultSearchRadius;
  int? scheduledRequestPreStartSeconds;
  int? numberOfLoopForNearestDriver;
  String? nearestDriverType;
  int? nearbyProvidersCallTime;
  int? providersRealtimeLocationUpdate;
  bool? sendSmsWhatsapp;
  bool? smsNotification;
  bool? emailNotification;
  bool? drawPathUserApp;
  bool? androidUserAppForceUpdate;
  bool? androidDriverAppForceUpdate;
  bool? iosUserAppForceUpdate;
  bool? iosDriverAppForceUpdate;
  bool? showEstimationDriver;
  bool? showEstimationUser;

  // Newly added fields
  String? customerAndroidAppVersion;
  bool? customerAndroidForceUpdate;
  String? driverAndroidAppVersion;
  bool? driverAndroidForceUpdate;
  String? customerIosAppVersion;
  bool? customerIosForceUpdate;
  String? driverIosAppVersion;
  bool? driverIosForceUpdate;
  bool? isAppUnderMaintenance;
  String? maintenanceScheduledUntil;
  bool? isAppUnderMaintenanceDriver;
  String? maintenanceScheduledUntilDriver;
  bool? isAppUnderMaintenanceCustomer;
  String? maintenanceScheduledUntilCustomer;

  Settings({
    this.adminCountry,
    this.adminCurrencyCode,
    this.adminCurrency,
    this.adminTimezone,
    this.displayDateTimezone,
    this.adminPhoneNumber,
    this.adminEmail,
    this.defaultMapLoadLatitude,
    this.defaultMapLoadLongitude,
    this.driverTimeoutInSeconds,
    this.defaultSearchRadius,
    this.scheduledRequestPreStartSeconds,
    this.numberOfLoopForNearestDriver,
    this.nearestDriverType,
    this.nearbyProvidersCallTime,
    this.providersRealtimeLocationUpdate,
    this.sendSmsWhatsapp,
    this.smsNotification,
    this.emailNotification,
    this.drawPathUserApp,
    this.androidUserAppForceUpdate,
    this.androidDriverAppForceUpdate,
    this.iosUserAppForceUpdate,
    this.iosDriverAppForceUpdate,
    this.showEstimationDriver,
    this.showEstimationUser,
    // Newly added fields
    this.customerAndroidAppVersion,
    this.customerAndroidForceUpdate,
    this.driverAndroidAppVersion,
    this.driverAndroidForceUpdate,
    this.customerIosAppVersion,
    this.customerIosForceUpdate,
    this.driverIosAppVersion,
    this.driverIosForceUpdate,
    this.isAppUnderMaintenance,
    this.maintenanceScheduledUntil,
    this.isAppUnderMaintenanceDriver,
    this.maintenanceScheduledUntilDriver,
    this.isAppUnderMaintenanceCustomer,
    this.maintenanceScheduledUntilCustomer,
  });

  factory Settings.fromJson(Map<String, dynamic> json) => Settings(
        adminCountry: json["admin_country"],
        adminCurrencyCode: json["admin_currency_code"],
        adminCurrency: json["admin_currency"],
        adminTimezone: json["admin_timezone"],
        displayDateTimezone: json["display_date_timezone"],
        adminPhoneNumber: json["admin_phoneNumber"],
        adminEmail: json["admin_email"],
        defaultMapLoadLatitude: json["default_map_load_latitude"],
        defaultMapLoadLongitude: json["default_map_load_longitude"],
        driverTimeoutInSeconds: json["driver_timeout_in_seconds"],
        defaultSearchRadius: json["default_search_radius"],
        scheduledRequestPreStartSeconds:
            json["Scheduled_request_pre_start_seconds"],
        numberOfLoopForNearestDriver: json["number_of_loop_for_nearest_driver"],
        nearestDriverType: json["nearest_driver_type"],
        nearbyProvidersCallTime: json["nearby_providers_call_time"],
        providersRealtimeLocationUpdate:
            json["providers_realtime_location_update"],
        sendSmsWhatsapp: json["send_sms_whatsapp"],
        smsNotification: json["sms_notification"],
        emailNotification: json["email_notification"],
        drawPathUserApp: json["draw_path_user_app"],
        androidUserAppForceUpdate: json["android_user_app_force_update"],
        androidDriverAppForceUpdate: json["android_driver_app_force_update"],
        iosUserAppForceUpdate: json["ios_user_app_force_update"],
        iosDriverAppForceUpdate: json["ios_driver_app_force_update"],
        showEstimationDriver: json["show_estimation_driver"],
        showEstimationUser: json["show_estimation_user"],
        customerAndroidAppVersion: json["customer_android_app_version"],
        customerAndroidForceUpdate: json["customer_android_force_update"],
        driverAndroidAppVersion: json["driver_android_app_version"],
        driverAndroidForceUpdate: json["driver_android_force_update"],
        customerIosAppVersion: json["customer_ios_app_version"],
        customerIosForceUpdate: json["customer_ios_force_update"],
        driverIosAppVersion: json["driver_ios_app_version"],
        driverIosForceUpdate: json["driver_ios_force_update"],
        isAppUnderMaintenance: json["is_app_under_maintenance"],
        maintenanceScheduledUntil: json["maintenance_scheduled_until"],
        isAppUnderMaintenanceDriver: json['is_driver_app_under_maintenance'],
        maintenanceScheduledUntilDriver:
            json['driver_maintenance_scheduled_until'],
        isAppUnderMaintenanceCustomer:
            json['is_customer_app_under_maintenance'],
        maintenanceScheduledUntilCustomer:
            json['customer_maintenance_scheduled_until'],
      );

  Map<String, dynamic> toJson() => {
        "admin_country": adminCountry,
        "admin_currency_code": adminCurrencyCode,
        "admin_currency": adminCurrency,
        "admin_timezone": adminTimezone,
        "display_date_timezone": displayDateTimezone,
        "admin_phoneNumber": adminPhoneNumber,
        "admin_email": adminEmail,
        "default_map_load_latitude": defaultMapLoadLatitude,
        "default_map_load_longitude": defaultMapLoadLongitude,
        "driver_timeout_in_seconds": driverTimeoutInSeconds,
        "default_search_radius": defaultSearchRadius,
        "Scheduled_request_pre_start_seconds": scheduledRequestPreStartSeconds,
        "number_of_loop_for_nearest_driver": numberOfLoopForNearestDriver,
        "nearest_driver_type": nearestDriverType,
        "nearby_providers_call_time": nearbyProvidersCallTime,
        "providers_realtime_location_update": providersRealtimeLocationUpdate,
        "send_sms_whatsapp": sendSmsWhatsapp,
        "sms_notification": smsNotification,
        "email_notification": emailNotification,
        "draw_path_user_app": drawPathUserApp,
        "android_user_app_force_update": androidUserAppForceUpdate,
        "android_driver_app_force_update": androidDriverAppForceUpdate,
        "ios_user_app_force_update": iosUserAppForceUpdate,
        "ios_driver_app_force_update": iosDriverAppForceUpdate,
        "show_estimation_driver": showEstimationDriver,
        "show_estimation_user": showEstimationUser,
        // Newly added fields
        "customer_android_app_version": customerAndroidAppVersion,
        "customer_android_force_update": customerAndroidForceUpdate,
        "driver_android_app_version": driverAndroidAppVersion,
        "driver_android_force_update": driverAndroidForceUpdate,
        "customer_ios_app_version": customerIosAppVersion,
        "customer_ios_force_update": customerIosForceUpdate,
        "driver_ios_app_version": driverIosAppVersion,
        "driver_ios_force_update": driverIosForceUpdate,
        "is_app_under_maintenance": isAppUnderMaintenance,
        "maintenance_scheduled_until": maintenanceScheduledUntil,
        "is_driver_app_under_maintenance": isAppUnderMaintenanceDriver,
        "driver_maintenance_scheduled_until": maintenanceScheduledUntilDriver,
        "is_customer_app_under_maintenance": isAppUnderMaintenanceCustomer,
        "customer_maintenance_scheduled_until":
            maintenanceScheduledUntilCustomer,
      };
}
