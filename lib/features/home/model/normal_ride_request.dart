// To parse this JSON data, do
//
//     final normalRideRequest = normalRideRequestFromJson(jsonString);

import 'dart:convert';

NormalRideRequest normalRideRequestFromJson(String str) =>
    NormalRideRequest.fromJson(json.decode(str));

String normalRideRequestToJson(NormalRideRequest data) =>
    json.encode(data.toJson());

class NormalRideRequest {
  String? type;
  Payload? payload;

  NormalRideRequest({
    this.type,
    this.payload,
  });

  factory NormalRideRequest.fromJson(Map<String, dynamic> json) =>
      NormalRideRequest(
        type: json["type"],
        payload:
            json["payload"] == null ? null : Payload.fromJson(json["payload"]),
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "payload": payload?.toJson(),
      };
}

class Payload {
  String? accessability;
  int? distanceInMeters;
  int? etaInSeconds;
  Location? location;
  double? totalAmount;
  String? rideId;
  String? rideReqId;
  String? rideService;
  String? rideName;
  String? polyline;

  Payload({
    this.accessability,
    this.distanceInMeters,
    this.etaInSeconds,
    this.location,
    this.totalAmount,
    this.rideId,
    this.rideReqId,
    this.rideService,
    this.rideName,
    this.polyline,
  });

  factory Payload.fromJson(Map<String, dynamic> json) => Payload(
        accessability: json["accessability"],
        distanceInMeters: json["distance_in_meters"],
        etaInSeconds: json["eta_in_seconds"],
        location: json["location"] == null
            ? null
            : Location.fromJson(json["location"]),
        totalAmount: json["total_amount"]?.toDouble(),
        rideId: json["ride_id"],
        rideReqId: json["ride_req_id"],
        rideService: json["ride_service"],
        rideName: json["ride_name"],
        polyline: json["polyline"],
      );

  Map<String, dynamic> toJson() => {
        "accessability": accessability,
        "distance_in_meters": distanceInMeters,
        "eta_in_seconds": etaInSeconds,
        "location": location?.toJson(),
        "total_amount": totalAmount,
        "ride_id": rideId,
        "ride_req_id": rideReqId,
        "ride_service": rideService,
        "ride_name": rideName,
        "polyline": polyline,
      };
}

class Location {
  DropOff? dropOff;
  DropOff? pickup;
  List<dynamic>? stops;
  List<dynamic>? optimizedStops;

  Location({
    this.dropOff,
    this.pickup,
    this.stops,
    this.optimizedStops,
  });

  factory Location.fromJson(Map<String, dynamic> json) => Location(
        dropOff: json["drop_off"] == null
            ? null
            : DropOff.fromJson(json["drop_off"]),
        pickup:
            json["pickup"] == null ? null : DropOff.fromJson(json["pickup"]),
        stops: json["stops"] == null
            ? []
            : List<dynamic>.from(json["stops"]!.map((x) => x)),
        optimizedStops: json["optimizedStops"] == null
            ? []
            : List<dynamic>.from(json["optimizedStops"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "drop_off": dropOff?.toJson(),
        "pickup": pickup?.toJson(),
        "stops": stops == null ? [] : List<dynamic>.from(stops!.map((x) => x)),
        "optimizedStops": optimizedStops == null
            ? []
            : List<dynamic>.from(optimizedStops!.map((x) => x)),
      };
}

class DropOff {
  Coordinates? coordinates;
  String? address;

  DropOff({
    this.coordinates,
    this.address,
  });

  factory DropOff.fromJson(Map<String, dynamic> json) => DropOff(
        coordinates: json["coordinates"] == null
            ? null
            : Coordinates.fromJson(json["coordinates"]),
        address: json["address"],
      );

  Map<String, dynamic> toJson() => {
        "coordinates": coordinates?.toJson(),
        "address": address,
      };
}

class Coordinates {
  double? latitude;
  double? longitude;

  Coordinates({
    this.latitude,
    this.longitude,
  });

  factory Coordinates.fromJson(Map<String, dynamic> json) => Coordinates(
        latitude: json["latitude"]?.toDouble(),
        longitude: json["longitude"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
      };
}
