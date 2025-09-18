// To parse this JSON data, do
//
//     final activeTripModel = activeTripModelFromJson(jsonString);

import 'dart:convert';

ActiveTripModel activeTripModelFromJson(String str) =>
    ActiveTripModel.fromJson(json.decode(str));

String activeTripModelToJson(ActiveTripModel data) =>
    json.encode(data.toJson());

class ActiveTripModel {
  bool? success;
  String? message;
  Data? data;
  int? statusCode;

  ActiveTripModel({
    this.success,
    this.message,
    this.data,
    this.statusCode,
  });

  factory ActiveTripModel.fromJson(Map<String, dynamic> json) =>
      ActiveTripModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        statusCode: json["statusCode"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data?.toJson(),
        "statusCode": statusCode,
      };
}

class Data {
  DriverInfo? driverInfo;
  VehicleInfo? vehicleInfo;
  String? id;
  String? countryId;
  String? cityId;
  String? zoneId;
  String? customerId;
  String? driverId;
  RideTypeId? rideTypeId;
  RideRequest? rideRequest;
  String? paymentIntentId;
  String? paymentMethodId;
  String? customerStripeId;
  double? capturedAmount;
  double? farePrice;
  double? totalPrice;
  double? vat;
  double? payToDriver;
  double? platformCharges;
  String? toCurrency;
  String? fromCurrency;
  double? cancellationCharges;
  bool? isBidding;
  String? quotedFare;
  dynamic scheduledAt;
  DateTime? requestedAt;
  String? status;
  String? rideService;
  dynamic startedAt;
  dynamic onrouteAt;
  dynamic arrivedAt;
  DateTime? acceptedAt;
  dynamic rejectedAt;
  dynamic cancelledAt;
  dynamic validateAt;
  dynamic completedAt;
  List<dynamic>? rejectedDrivers;
  List<String>? requestedDrivers;
  bool? isDriverCancelled;
  bool? isCustomerCancelled;
  bool? isDeleted;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  int? timeToRespond;
  String? conversationId;
  String? organizationId;
  String? vehicleId;
  String? cancelledReason;
  String? driverToPickUpPolyline;
  String? pickUpToDropOffPolyline;
  dynamic timeLeftToRespond;
  CustomerInfo? customerInfo;

  Data({
    this.driverInfo,
    this.vehicleInfo,
    this.id,
    this.countryId,
    this.cityId,
    this.zoneId,
    this.customerId,
    this.driverId,
    this.rideTypeId,
    this.rideRequest,
    this.paymentIntentId,
    this.paymentMethodId,
    this.customerStripeId,
    this.capturedAmount,
    this.farePrice,
    this.totalPrice,
    this.vat,
    this.payToDriver,
    this.platformCharges,
    this.toCurrency,
    this.fromCurrency,
    this.cancellationCharges,
    this.isBidding,
    this.quotedFare,
    this.scheduledAt,
    this.requestedAt,
    this.status,
    this.rideService,
    this.startedAt,
    this.onrouteAt,
    this.arrivedAt,
    this.acceptedAt,
    this.rejectedAt,
    this.cancelledAt,
    this.validateAt,
    this.completedAt,
    this.rejectedDrivers,
    this.requestedDrivers,
    this.isDriverCancelled,
    this.isCustomerCancelled,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.timeToRespond,
    this.conversationId,
    this.organizationId,
    this.vehicleId,
    this.cancelledReason,
    this.driverToPickUpPolyline,
    this.pickUpToDropOffPolyline,
    this.timeLeftToRespond,
    this.customerInfo,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        driverInfo: json["driver_info"] == null
            ? null
            : DriverInfo.fromJson(json["driver_info"]),
        vehicleInfo: json["vehicle_info"] == null
            ? null
            : VehicleInfo.fromJson(json["vehicle_info"]),
        id: json["_id"],
        countryId: json["country_id"],
        cityId: json["city_id"],
        zoneId: json["zone_id"],
        customerId: json["customer_id"],
        driverId: json["driver_id"],
        rideTypeId: json["ride_type_id"] == null
            ? null
            : RideTypeId.fromJson(json["ride_type_id"]),
        rideRequest: json["ride_request"] == null
            ? null
            : RideRequest.fromJson(json["ride_request"]),
        paymentIntentId: json["payment_intent_id"],
        paymentMethodId: json["payment_method_id"],
        customerStripeId: json["customer_stripe_id"],
        capturedAmount: json["captured_amount"]?.toDouble(),
        farePrice: json["fare_price"]?.toDouble(),
        totalPrice: json["total_price"]?.toDouble(),
        vat: json["vat"]?.toDouble(),
        payToDriver: json["pay_to_driver"]?.toDouble(),
        platformCharges: json["platform_charges"]?.toDouble(),
        toCurrency: json["to_currency"],
        fromCurrency: json["from_currency"],
        cancellationCharges: json["cancellation_charges"]?.toDouble(),
        isBidding: json["is_bidding"],
        quotedFare: json["quoted_fare"],
        scheduledAt: json["scheduled_at"],
        requestedAt: json["requested_at"] == null
            ? null
            : DateTime.parse(json["requested_at"]),
        status: json["status"],
        rideService: json["ride_service"],
        startedAt: json["started_at"],
        onrouteAt: json["onroute_at"],
        arrivedAt: json["arrived_at"],
        acceptedAt: json["accepted_at"] == null
            ? null
            : DateTime.parse(json["accepted_at"]),
        rejectedAt: json["rejected_at"],
        cancelledAt: json["cancelled_at"],
        validateAt: json["validate_at"],
        completedAt: json["completed_at"],
        rejectedDrivers: json["rejected_drivers"] == null
            ? []
            : List<dynamic>.from(json["rejected_drivers"]!.map((x) => x)),
        requestedDrivers: json["requested_drivers"] == null
            ? []
            : List<String>.from(json["requested_drivers"]!.map((x) => x)),
        isDriverCancelled: json["is_driver_cancelled"],
        isCustomerCancelled: json["is_customer_cancelled"],
        isDeleted: json["is_deleted"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        timeToRespond: json["time_to_respond"],
        conversationId: json["conversation_id"],
        organizationId: json["organization_id"],
        vehicleId: json["vehicle_id"],
        cancelledReason: json["cancelled_reason"],
        driverToPickUpPolyline: json["driver_to_pick_up_polyline"],
        pickUpToDropOffPolyline: json["pick_up_to_drop_off_polyline"],
        timeLeftToRespond: json["time_left_to_respond"],
        customerInfo: json["customer_info"] == null
            ? null
            : CustomerInfo.fromJson(json["customer_info"]),
      );

  Map<String, dynamic> toJson() => {
        "driver_info": driverInfo?.toJson(),
        "vehicle_info": vehicleInfo?.toJson(),
        "_id": id,
        "country_id": countryId,
        "city_id": cityId,
        "zone_id": zoneId,
        "customer_id": customerId,
        "driver_id": driverId,
        "ride_type_id": rideTypeId?.toJson(),
        "ride_request": rideRequest?.toJson(),
        "payment_intent_id": paymentIntentId,
        "payment_method_id": paymentMethodId,
        "customer_stripe_id": customerStripeId,
        "captured_amount": capturedAmount,
        "fare_price": farePrice,
        "total_price": totalPrice,
        "vat": vat,
        "pay_to_driver": payToDriver,
        "platform_charges": platformCharges,
        "to_currency": toCurrency,
        "from_currency": fromCurrency,
        "cancellation_charges": cancellationCharges,
        "is_bidding": isBidding,
        "quoted_fare": quotedFare,
        "scheduled_at": scheduledAt,
        "requested_at": requestedAt?.toIso8601String(),
        "status": status,
        "ride_service": rideService,
        "started_at": startedAt,
        "onroute_at": onrouteAt,
        "arrived_at": arrivedAt,
        "accepted_at": acceptedAt?.toIso8601String(),
        "rejected_at": rejectedAt,
        "cancelled_at": cancelledAt,
        "validate_at": validateAt,
        "completed_at": completedAt,
        "rejected_drivers": rejectedDrivers == null
            ? []
            : List<dynamic>.from(rejectedDrivers!.map((x) => x)),
        "requested_drivers": requestedDrivers == null
            ? []
            : List<dynamic>.from(requestedDrivers!.map((x) => x)),
        "is_driver_cancelled": isDriverCancelled,
        "is_customer_cancelled": isCustomerCancelled,
        "is_deleted": isDeleted,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "time_to_respond": timeToRespond,
        "conversation_id": conversationId,
        "organization_id": organizationId,
        "vehicle_id": vehicleId,
        "cancelled_reason": cancelledReason,
        "driver_to_pick_up_polyline": driverToPickUpPolyline,
        "pick_up_to_drop_off_polyline": pickUpToDropOffPolyline,
        "time_left_to_respond": timeLeftToRespond,
        "customer_info": customerInfo?.toJson(),
      };
}

class RideTypeId {
  String? id;
  String? name;
  int? numberOfSeats;

  RideTypeId({
    this.id,
    this.name,
    this.numberOfSeats,
  });

  factory RideTypeId.fromJson(Map<String, dynamic> json) => RideTypeId(
        id: json["_id"],
        name: json["name"],
        numberOfSeats: json["number_of_seats"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "number_of_seats": numberOfSeats,
      };
}

class CustomerInfo {
  LastLocation? lastLocation;
  String? id;
  String? email;
  int? v;
  DateTime? createdAt;
  String? designation;
  bool? isBlocked;
  bool? isCompleted;
  bool? isDeleted;
  bool? isEmailVerified;
  bool? isPhoneVerified;
  String? role;
  String? status;
  DateTime? updatedAt;
  String? phone;
  String? deviceId;
  String? firstName;
  String? fullName;
  String? language;
  String? lastName;
  String? profilePic;
  String? provider;
  String? username;
  String? fcmToken;
  String? sessionId;
  double? ratings;

  CustomerInfo({
    this.lastLocation,
    this.id,
    this.email,
    this.v,
    this.createdAt,
    this.designation,
    this.isBlocked,
    this.isCompleted,
    this.isDeleted,
    this.isEmailVerified,
    this.isPhoneVerified,
    this.role,
    this.status,
    this.updatedAt,
    this.phone,
    this.deviceId,
    this.firstName,
    this.fullName,
    this.language,
    this.lastName,
    this.profilePic,
    this.provider,
    this.username,
    this.fcmToken,
    this.sessionId,
    this.ratings,
  });

  factory CustomerInfo.fromJson(Map<String, dynamic> json) => CustomerInfo(
        lastLocation: json["last_location"] == null
            ? null
            : LastLocation.fromJson(json["last_location"]),
        id: json["_id"],
        email: json["email"],
        v: json["__v"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        designation: json["designation"],
        isBlocked: json["is_blocked"],
        isCompleted: json["is_completed"],
        isDeleted: json["is_deleted"],
        isEmailVerified: json["is_email_verified"],
        isPhoneVerified: json["is_phone_verified"],
        role: json["role"],
        status: json["status"],
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        phone: json["phone"],
        deviceId: json["device_id"],
        firstName: json["first_name"],
        fullName: json["full_name"],
        language: json["language"],
        lastName: json["last_name"],
        profilePic: json["profile_pic"],
        provider: json["provider"],
        username: json["username"],
        fcmToken: json["fcm_token"],
        sessionId: json["session_id"],
        ratings: json["ratings"].toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "last_location": lastLocation?.toJson(),
        "_id": id,
        "email": email,
        "__v": v,
        "createdAt": createdAt?.toIso8601String(),
        "designation": designation,
        "is_blocked": isBlocked,
        "is_completed": isCompleted,
        "is_deleted": isDeleted,
        "is_email_verified": isEmailVerified,
        "is_phone_verified": isPhoneVerified,
        "role": role,
        "status": status,
        "updatedAt": updatedAt?.toIso8601String(),
        "phone": phone,
        "device_id": deviceId,
        "first_name": firstName,
        "full_name": fullName,
        "language": language,
        "last_name": lastName,
        "profile_pic": profilePic,
        "provider": provider,
        "username": username,
        "fcm_token": fcmToken,
        "session_id": sessionId,
        "ratings": ratings,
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

class DriverInfo {
  String? fullName;
  String? email;
  String? phone;

  DriverInfo({
    this.fullName,
    this.email,
    this.phone,
  });

  factory DriverInfo.fromJson(Map<String, dynamic> json) => DriverInfo(
        fullName: json["full_name"],
        email: json["email"],
        phone: json["phone"],
      );

  Map<String, dynamic> toJson() => {
        "full_name": fullName,
        "email": email,
        "phone": phone,
      };
}

class RideRequest {
  Location? pickupLocation;
  Location? dropoffLocation;
  String? id;
  String? countryId;
  String? cityId;
  String? zoneId;
  String? customerId;
  String? pickupAddress;
  String? dropoffAddress;
  List<Stop>? stops;
  List<OptimizedStop>? optimizedStops;
  String? bookedFor;
  String? accessiblity;
  String? type;
  int? distanceInMeters;
  int? totalEta;
  List<dynamic>? stopsEta;
  dynamic scheduledAt;
  bool? isDeleted;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? rideRequestId;

  RideRequest({
    this.pickupLocation,
    this.dropoffLocation,
    this.id,
    this.countryId,
    this.cityId,
    this.zoneId,
    this.customerId,
    this.pickupAddress,
    this.dropoffAddress,
    this.stops,
    this.optimizedStops,
    this.bookedFor,
    this.accessiblity,
    this.type,
    this.distanceInMeters,
    this.totalEta,
    this.stopsEta,
    this.scheduledAt,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.rideRequestId,
  });

  factory RideRequest.fromJson(Map<String, dynamic> json) => RideRequest(
        pickupLocation: json["pickup_location"] == null
            ? null
            : Location.fromJson(json["pickup_location"]),
        dropoffLocation: json["dropoff_location"] == null
            ? null
            : Location.fromJson(json["dropoff_location"]),
        id: json["_id"],
        countryId: json["country_id"],
        cityId: json["city_id"],
        zoneId: json["zone_id"],
        customerId: json["customer_id"],
        pickupAddress: json["pickup_address"],
        dropoffAddress: json["dropoff_address"],
        stops: json["stops"] == null
            ? []
            : List<Stop>.from(json["stops"]!.map((x) => Stop.fromJson(x))),
        optimizedStops: json["optimized_stops"] == null
            ? []
            : List<OptimizedStop>.from(
                json["optimized_stops"]!.map((x) => OptimizedStop.fromJson(x))),
        bookedFor: json["booked_for"],
        accessiblity: json["accessiblity"],
        type: json["type"],
        distanceInMeters: json["distance_in_meters"],
        totalEta: json["total_eta"],
        stopsEta: json["stops_eta"] == null
            ? []
            : List<dynamic>.from(json["stops_eta"]!.map((x) => x)),
        scheduledAt: json["scheduled_at"],
        isDeleted: json["is_deleted"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        rideRequestId: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "pickup_location": pickupLocation?.toJson(),
        "dropoff_location": dropoffLocation?.toJson(),
        "_id": id,
        "country_id": countryId,
        "city_id": cityId,
        "zone_id": zoneId,
        "customer_id": customerId,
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
        "distance_in_meters": distanceInMeters,
        "total_eta": totalEta,
        "stops_eta":
            stopsEta == null ? [] : List<dynamic>.from(stopsEta!.map((x) => x)),
        "scheduled_at": scheduledAt,
        "is_deleted": isDeleted,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "id": rideRequestId,
      };
}

class Stop {
  String? type;
  List<double>? coordinates;
  String? id;
  String? stopId;

  Stop({
    this.type,
    this.coordinates,
    this.id,
    this.stopId,
  });

  factory Stop.fromJson(Map<String, dynamic> json) => Stop(
        type: json["type"],
        coordinates: json["coordinates"] == null
            ? []
            : List<double>.from(json["coordinates"]!.map((x) => x?.toDouble())),
        id: json["_id"],
        stopId: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "coordinates": coordinates == null
            ? []
            : List<dynamic>.from(coordinates!.map((x) => x)),
        "_id": id,
        "id": stopId,
      };
}

class OptimizedStop {
  LocationClass? location;
  int? order;
  String? address;
  String? id;
  String? optimizedStopId;

  OptimizedStop({
    this.location,
    this.order,
    this.address,
    this.id,
    this.optimizedStopId,
  });

  factory OptimizedStop.fromJson(Map<String, dynamic> json) => OptimizedStop(
        location: json["location"] == null
            ? null
            : LocationClass.fromJson(json["location"]),
        order: json["order"],
        address: json["address"],
        id: json["_id"],
        optimizedStopId: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "location": location?.toJson(),
        "order": order,
        "address": address,
        "_id": id,
        "id": optimizedStopId,
      };
}

class LocationClass {
  double? longitude;
  double? latitude;

  LocationClass({
    this.longitude,
    this.latitude,
  });

  factory LocationClass.fromJson(Map<String, dynamic> json) => LocationClass(
        longitude: json["longitude"]?.toDouble(),
        latitude: json["latitude"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "longitude": longitude,
        "latitude": latitude,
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

class VehicleInfo {
  String? vin;
  String? registrationNumber;

  VehicleInfo({
    this.vin,
    this.registrationNumber,
  });

  factory VehicleInfo.fromJson(Map<String, dynamic> json) => VehicleInfo(
        vin: json["vin"],
        registrationNumber: json["registration_number"],
      );

  Map<String, dynamic> toJson() => {
        "vin": vin,
        "registration_number": registrationNumber,
      };
}
