// To parse this JSON data, do
//
//     final rideHistoryModel = rideHistoryModelFromJson(jsonString);

import 'dart:convert';

RideHistoryModel rideHistoryModelFromJson(String str) =>
    RideHistoryModel.fromJson(json.decode(str));

String rideHistoryModelToJson(RideHistoryModel data) =>
    json.encode(data.toJson());

class RideHistoryModel {
  bool? success;
  String? message;
  Data? data;
  int? statusCode;

  RideHistoryModel({
    this.success,
    this.message,
    this.data,
    this.statusCode,
  });

  factory RideHistoryModel.fromJson(Map<String, dynamic> json) =>
      RideHistoryModel(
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
  Rides? rides;

  Data({
    this.rides,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        rides: json["rides"] == null ? null : Rides.fromJson(json["rides"]),
      );

  Map<String, dynamic> toJson() => {
        "rides": rides?.toJson(),
      };
}

class Rides {
  List<Result>? results;
  String? page;
  String? limit;
  int? totalPages;
  int? totalResults;
  bool? isNextPage;
  bool? isPreviousPage;

  Rides({
    this.results,
    this.page,
    this.limit,
    this.totalPages,
    this.totalResults,
    this.isNextPage,
    this.isPreviousPage,
  });

  factory Rides.fromJson(Map<String, dynamic> json) => Rides(
        results: json["results"] == null
            ? []
            : List<Result>.from(
                json["results"]!.map((x) => Result.fromJson(x))),
        page: json["page"],
        limit: json["limit"],
        totalPages: json["totalPages"],
        totalResults: json["totalResults"],
        isNextPage: json["isNextPage"],
        isPreviousPage: json["isPreviousPage"],
      );

  Map<String, dynamic> toJson() => {
        "results": results == null
            ? []
            : List<dynamic>.from(results!.map((x) => x.toJson())),
        "page": page,
        "limit": limit,
        "totalPages": totalPages,
        "totalResults": totalResults,
        "isNextPage": isNextPage,
        "isPreviousPage": isPreviousPage,
      };
}

class Result {
  ErInfo? customerInfo;
  ErInfo? driverInfo;
  VehicleInfo? vehicleInfo;
  String? id;
  String? countryId;
  String? cityId;
  String? zoneId;
  String? customerId;
  String? driverId;
  dynamic rideTypeId;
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
  int? bidCount;
  int? retryDriversCount;
  int? maxRetryDriversCount;
  bool? isBidding;
  String? quotedFare;
  dynamic scheduledAt;
  DateTime? requestedAt;
  String? status;
  String? paymentStatus;
  String? rideService;
  DateTime? startedAt;
  DateTime? onrouteAt;
  DateTime? arrivedAt;
  DateTime? acceptedAt;
  dynamic rejectedAt;
  dynamic cancelledAt;
  DateTime? validateAt;
  DateTime? completedAt;
  dynamic endAt;
  dynamic customerInvoiceSeenAt;
  dynamic driverInvoiceSeenAt;
  List<dynamic>? rejectedDrivers;
  List<String>? requestedDrivers;
  bool? isDriverCancelled;
  bool? isCustomerCancelled;
  bool? isSystemCancelled;
  bool? isRideEnd;
  bool? isCustomerInvoiceSeen;
  bool? isDriverInvoiceSeen;
  bool? isDeleted;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  int? timeToRespond;
  String? conversationId;
  String? organizationId;
  String? vehicleId;
  Ratings? ratings;

  Result({
    this.customerInfo,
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
    this.bidCount,
    this.retryDriversCount,
    this.maxRetryDriversCount,
    this.isBidding,
    this.quotedFare,
    this.scheduledAt,
    this.requestedAt,
    this.status,
    this.paymentStatus,
    this.rideService,
    this.startedAt,
    this.onrouteAt,
    this.arrivedAt,
    this.acceptedAt,
    this.rejectedAt,
    this.cancelledAt,
    this.validateAt,
    this.completedAt,
    this.endAt,
    this.customerInvoiceSeenAt,
    this.driverInvoiceSeenAt,
    this.rejectedDrivers,
    this.requestedDrivers,
    this.isDriverCancelled,
    this.isCustomerCancelled,
    this.isSystemCancelled,
    this.isRideEnd,
    this.isCustomerInvoiceSeen,
    this.isDriverInvoiceSeen,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.timeToRespond,
    this.conversationId,
    this.organizationId,
    this.vehicleId,
    this.ratings,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        customerInfo: json["customer_info"] == null
            ? null
            : ErInfo.fromJson(json["customer_info"]),
        driverInfo: json["driver_info"] == null
            ? null
            : ErInfo.fromJson(json["driver_info"]),
        vehicleInfo: json["vehicle_info"] == null
            ? null
            : VehicleInfo.fromJson(json["vehicle_info"]),
        id: json["_id"],
        countryId: json["country_id"],
        cityId: json["city_id"],
        zoneId: json["zone_id"],
        customerId: json["customer_id"],
        driverId: json["driver_id"],
        rideTypeId: json["ride_type_id"],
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
        bidCount: json["bid_count"],
        retryDriversCount: json["retry_drivers_count"],
        maxRetryDriversCount: json["max_retry_drivers_count"],
        isBidding: json["is_bidding"],
        quotedFare: json["quoted_fare"],
        scheduledAt: json["scheduled_at"],
        requestedAt: json["requested_at"] == null
            ? null
            : DateTime.parse(json["requested_at"]),
        status: json["status"],
        paymentStatus: json["payment_status"],
        rideService: json["ride_service"],
        startedAt: json["started_at"] == null
            ? null
            : DateTime.parse(json["started_at"]),
        onrouteAt: json["onroute_at"] == null
            ? null
            : DateTime.parse(json["onroute_at"]),
        arrivedAt: json["arrived_at"] == null
            ? null
            : DateTime.parse(json["arrived_at"]),
        acceptedAt: json["accepted_at"] == null
            ? null
            : DateTime.parse(json["accepted_at"]),
        rejectedAt: json["rejected_at"],
        cancelledAt: json["cancelled_at"],
        validateAt: json["validate_at"] == null
            ? null
            : DateTime.parse(json["validate_at"]),
        completedAt: json["completed_at"] == null
            ? null
            : DateTime.parse(json["completed_at"]),
        endAt: json["end_at"],
        customerInvoiceSeenAt: json["customer_invoice_seen_at"],
        driverInvoiceSeenAt: json["driver_invoice_seen_at"],
        rejectedDrivers: json["rejected_drivers"] == null
            ? []
            : List<dynamic>.from(json["rejected_drivers"]!.map((x) => x)),
        requestedDrivers: json["requested_drivers"] == null
            ? []
            : List<String>.from(json["requested_drivers"]!.map((x) => x)),
        isDriverCancelled: json["is_driver_cancelled"],
        isCustomerCancelled: json["is_customer_cancelled"],
        isSystemCancelled: json["is_system_cancelled"],
        isRideEnd: json["is_ride_end"],
        isCustomerInvoiceSeen: json["is_customer_invoice_seen"],
        isDriverInvoiceSeen: json["is_driver_invoice_seen"],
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
        ratings:
            json["ratings"] == null ? null : Ratings.fromJson(json["ratings"]),
      );

  Map<String, dynamic> toJson() => {
        "customer_info": customerInfo?.toJson(),
        "driver_info": driverInfo?.toJson(),
        "vehicle_info": vehicleInfo?.toJson(),
        "_id": id,
        "country_id": countryId,
        "city_id": cityId,
        "zone_id": zoneId,
        "customer_id": customerId,
        "driver_id": driverId,
        "ride_type_id": rideTypeId,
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
        "bid_count": bidCount,
        "retry_drivers_count": retryDriversCount,
        "max_retry_drivers_count": maxRetryDriversCount,
        "is_bidding": isBidding,
        "quoted_fare": quotedFare,
        "scheduled_at": scheduledAt,
        "requested_at": requestedAt?.toIso8601String(),
        "status": status,
        "payment_status": paymentStatus,
        "ride_service": rideService,
        "started_at": startedAt?.toIso8601String(),
        "onroute_at": onrouteAt?.toIso8601String(),
        "arrived_at": arrivedAt?.toIso8601String(),
        "accepted_at": acceptedAt?.toIso8601String(),
        "rejected_at": rejectedAt,
        "cancelled_at": cancelledAt,
        "validate_at": validateAt?.toIso8601String(),
        "completed_at": completedAt?.toIso8601String(),
        "end_at": endAt,
        "customer_invoice_seen_at": customerInvoiceSeenAt,
        "driver_invoice_seen_at": driverInvoiceSeenAt,
        "rejected_drivers": rejectedDrivers == null
            ? []
            : List<dynamic>.from(rejectedDrivers!.map((x) => x)),
        "requested_drivers": requestedDrivers == null
            ? []
            : List<dynamic>.from(requestedDrivers!.map((x) => x)),
        "is_driver_cancelled": isDriverCancelled,
        "is_customer_cancelled": isCustomerCancelled,
        "is_system_cancelled": isSystemCancelled,
        "is_ride_end": isRideEnd,
        "is_customer_invoice_seen": isCustomerInvoiceSeen,
        "is_driver_invoice_seen": isDriverInvoiceSeen,
        "is_deleted": isDeleted,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "time_to_respond": timeToRespond,
        "conversation_id": conversationId,
        "organization_id": organizationId,
        "vehicle_id": vehicleId,
        "ratings": ratings?.toJson(),
      };
}

class ErInfo {
  String? fullName;
  String? email;
  String? phone;
  String? username;

  ErInfo({
    this.fullName,
    this.email,
    this.phone,
    this.username,
  });

  factory ErInfo.fromJson(Map<String, dynamic> json) => ErInfo(
        fullName: json["full_name"],
        email: json["email"],
        phone: json["phone"],
        username: json["username"],
      );

  Map<String, dynamic> toJson() => {
        "full_name": fullName,
        "email": email,
        "phone": phone,
        "username": username,
      };
}

class Ratings {
  dynamic customerRating;
  DriverRating? driverRating;

  Ratings({
    this.customerRating,
    this.driverRating,
  });

  factory Ratings.fromJson(Map<String, dynamic> json) => Ratings(
        customerRating: json["customer_rating"],
        driverRating: json["driver_rating"] == null
            ? null
            : DriverRating.fromJson(json["driver_rating"]),
      );

  Map<String, dynamic> toJson() => {
        "customer_rating": customerRating,
        "driver_rating": driverRating?.toJson(),
      };
}

class DriverRating {
  String? id;
  String? rideId;
  String? customerId;
  String? driverId;
  int? rating;
  String? comment;
  String? givenBy;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  DriverRating({
    this.id,
    this.rideId,
    this.customerId,
    this.driverId,
    this.rating,
    this.comment,
    this.givenBy,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory DriverRating.fromJson(Map<String, dynamic> json) => DriverRating(
        id: json["_id"],
        rideId: json["ride_id"],
        customerId: json["customer_id"],
        driverId: json["driver_id"],
        rating: json["rating"],
        comment: json["comment"],
        givenBy: json["given_by"],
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
        "ride_id": rideId,
        "customer_id": customerId,
        "driver_id": driverId,
        "rating": rating,
        "comment": comment,
        "given_by": givenBy,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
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
  List<dynamic>? stops;
  List<dynamic>? optimizedStops;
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
            : List<dynamic>.from(json["stops"]!.map((x) => x)),
        optimizedStops: json["optimized_stops"] == null
            ? []
            : List<dynamic>.from(json["optimized_stops"]!.map((x) => x)),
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
        "stops": stops == null ? [] : List<dynamic>.from(stops!.map((x) => x)),
        "optimized_stops": optimizedStops == null
            ? []
            : List<dynamic>.from(optimizedStops!.map((x) => x)),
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
