// To parse this JSON data, do
//
//     final heatMapsModel = heatMapsModelFromJson(jsonString);

import 'dart:convert';

HeatMapsModel heatMapsModelFromJson(String str) =>
    HeatMapsModel.fromJson(json.decode(str));

String heatMapsModelToJson(HeatMapsModel data) => json.encode(data.toJson());

class HeatMapsModel {
  bool? success;
  String? message;
  Data? data;
  int? statusCode;

  HeatMapsModel({
    this.success,
    this.message,
    this.data,
    this.statusCode,
  });

  factory HeatMapsModel.fromJson(Map<String, dynamic> json) => HeatMapsModel(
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
  List<Location>? locations;

  Data({
    this.locations,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        locations: json["locations"] == null
            ? []
            : List<Location>.from(
                json["locations"]!.map((x) => Location.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "locations": locations == null
            ? []
            : List<dynamic>.from(locations!.map((x) => x.toJson())),
      };
}

class Location {
  List<double>? center;
  List<List<double>>? locations;
  int? intensity;

  Location({
    this.center,
    this.locations,
    this.intensity,
  });

  factory Location.fromJson(Map<String, dynamic> json) => Location(
        center: json["center"] == null
            ? []
            : List<double>.from(json["center"]!.map((x) => x?.toDouble())),
        locations: json["locations"] == null
            ? []
            : List<List<double>>.from(json["locations"]!
                .map((x) => List<double>.from(x.map((x) => x?.toDouble())))),
        intensity: json["intensity"],
      );

  Map<String, dynamic> toJson() => {
        "center":
            center == null ? [] : List<dynamic>.from(center!.map((x) => x)),
        "locations": locations == null
            ? []
            : List<dynamic>.from(
                locations!.map((x) => List<dynamic>.from(x.map((x) => x)))),
        "intensity": intensity,
      };
}
