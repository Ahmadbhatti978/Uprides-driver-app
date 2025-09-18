// To parse this JSON data, do
//
//     final newDriverAnalyticsModel = newDriverAnalyticsModelFromJson(jsonString);

import 'dart:convert';

NewDriverAnalyticsModel newDriverAnalyticsModelFromJson(String str) =>
    NewDriverAnalyticsModel.fromJson(json.decode(str));

String newDriverAnalyticsModelToJson(NewDriverAnalyticsModel data) =>
    json.encode(data.toJson());

class NewDriverAnalyticsModel {
  bool? success;
  Data? data;

  NewDriverAnalyticsModel({
    this.success,
    this.data,
  });

  factory NewDriverAnalyticsModel.fromJson(Map<String, dynamic> json) =>
      NewDriverAnalyticsModel(
        success: json["success"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data?.toJson(),
      };
}

class Data {
  WeeklySummary? weeklySummary;

  Data({
    this.weeklySummary,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        weeklySummary: json["weekly_summary"] == null
            ? null
            : WeeklySummary.fromJson(json["weekly_summary"]),
      );

  Map<String, dynamic> toJson() => {
        "weekly_summary": weeklySummary?.toJson(),
      };
}

class WeeklySummary {
  DateTime? weekStart;
  int? totalTrips;
  DateTime? firstTripOfWeek;
  DateTime? lastTripOfWeek;
  DateTime? lastOnline;
  DateTime? startedWorkingWeek;
  double? driverOnlineTime;
  int? totalCompleted;
  int? totalAccepted;
  int? totalTripsCancelled;
  double? totalAcceptanceRatio;
  double? totalCancellationRatio;
  double? totalCompletionRatio;
  double? tripsPerHour;
  double? totalProfit;
  double? totalVat;
  double? totalPlatformCharges;
  String? onTheTrip;
  String? onTheRoad;
  String? available;

  WeeklySummary({
    this.weekStart,
    this.totalTrips,
    this.firstTripOfWeek,
    this.lastTripOfWeek,
    this.lastOnline,
    this.startedWorkingWeek,
    this.driverOnlineTime,
    this.totalCompleted,
    this.totalAccepted,
    this.totalTripsCancelled,
    this.totalAcceptanceRatio,
    this.totalCancellationRatio,
    this.totalCompletionRatio,
    this.tripsPerHour,
    this.totalProfit,
    this.totalVat,
    this.totalPlatformCharges,
    this.onTheTrip,
    this.onTheRoad,
    this.available,
  });

  factory WeeklySummary.fromJson(Map<String, dynamic> json) => WeeklySummary(
        weekStart: json["week_start"] == null
            ? null
            : DateTime.parse(json["week_start"]),
        totalTrips: json["total_trips"],
        firstTripOfWeek: json["first_trip_of_week"] == null
            ? null
            : DateTime.parse(json["first_trip_of_week"]),
        lastTripOfWeek: json["last_trip_of_week"] == null
            ? null
            : DateTime.parse(json["last_trip_of_week"]),
        lastOnline: json["last_online"] == null
            ? null
            : DateTime.parse(json["last_online"]),
        startedWorkingWeek: json["started_working_week"] == null
            ? null
            : DateTime.parse(json["started_working_week"]),
        driverOnlineTime: json["driver_online_time"]?.toDouble(),
        totalCompleted: json["total_completed"],
        totalAccepted: json["total_accepted"],
        totalTripsCancelled: json["total_trips_cancelled"],
        totalAcceptanceRatio: json["total_acceptance_ratio"]?.toDouble(),
        totalCancellationRatio: json["total_cancellation_ratio"]?.toDouble(),
        totalCompletionRatio: json["total_completion_ratio"]?.toDouble(),
        tripsPerHour: json["trips_per_hour"]?.toDouble(),
        totalProfit: json["total_profit"]?.toDouble(),
        totalVat: json["total_vat"]?.toDouble(),
        totalPlatformCharges: json["total_platform_charges"]?.toDouble(),
        onTheTrip: json["on_the_trip"],
        onTheRoad: json["on_the_road"],
        available: json["available"],
      );

  Map<String, dynamic> toJson() => {
        "week_start": weekStart?.toIso8601String(),
        "total_trips": totalTrips,
        "first_trip_of_week": firstTripOfWeek?.toIso8601String(),
        "last_trip_of_week": lastTripOfWeek?.toIso8601String(),
        "last_online": lastOnline?.toIso8601String(),
        "started_working_week": startedWorkingWeek?.toIso8601String(),
        "driver_online_time": driverOnlineTime,
        "total_completed": totalCompleted,
        "total_accepted": totalAccepted,
        "total_trips_cancelled": totalTripsCancelled,
        "total_acceptance_ratio": totalAcceptanceRatio,
        "total_cancellation_ratio": totalCancellationRatio,
        "total_completion_ratio": totalCompletionRatio,
        "trips_per_hour": tripsPerHour,
        "total_profit": totalProfit,
        "total_vat": totalVat,
        "total_platform_charges": totalPlatformCharges,
        "on_the_trip": onTheTrip,
        "on_the_road": onTheRoad,
        "available": available,
      };
}
