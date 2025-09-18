// To parse this JSON data, do
//
//     final driveranalyticsmodel = driveranalyticsmodelFromJson(jsonString);

import 'dart:convert';

DriverAnalyticsModel driveranalyticsmodelFromJson(String str) =>
    DriverAnalyticsModel.fromJson(json.decode(str));

String driveranalyticsmodelToJson(DriverAnalyticsModel data) =>
    json.encode(data.toJson());

class DriverAnalyticsModel {
  double? totalEarned;
  int? acceptedRides;
  int? totalRides;
  String? ratingPercent;
  int? priorityLevel;

  DriverAnalyticsModel({
    this.totalEarned,
    this.acceptedRides,
    this.totalRides,
    this.ratingPercent,
    this.priorityLevel,
  });

  factory DriverAnalyticsModel.fromJson(Map<String, dynamic> json) =>
      DriverAnalyticsModel(
        totalEarned: json["totalEarned"]?.toDouble(),
        acceptedRides: json["acceptedRides"],
        totalRides: json["totalRides"],
        ratingPercent: json["ratingPercent"],
        priorityLevel: json["priorityLevel"],
      );

  Map<String, dynamic> toJson() => {
        "totalEarned": totalEarned,
        "acceptedRides": acceptedRides,
        "totalRides": totalRides,
        "ratingPercent": ratingPercent,
        "priorityLevel": priorityLevel,
      };
}
