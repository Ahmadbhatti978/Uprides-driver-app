// To parse this JSON data, do
//
//     final invoiceModel = invoiceModelFromJson(jsonString);

import 'dart:convert';

InvoiceModel invoiceModelFromJson(String str) =>
    InvoiceModel.fromJson(json.decode(str));

String invoiceModelToJson(InvoiceModel data) => json.encode(data.toJson());

class InvoiceModel {
  bool? success;
  String? message;
  Data? data;
  int? statusCode;

  InvoiceModel({
    this.success,
    this.message,
    this.data,
    this.statusCode,
  });

  factory InvoiceModel.fromJson(Map<String, dynamic> json) => InvoiceModel(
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
  double? fare;
  double? total;
  double? vat;
  double? driverEarnings;
  double? cancellationCharges;
  double? distance;
  double? duration;

  Data({
    this.fare,
    this.total,
    this.vat,
    this.driverEarnings,
    this.cancellationCharges,
    this.distance,
    this.duration,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        fare: json["fare"]?.toDouble(),
        total: json["total"]?.toDouble(),
        vat: json["vat"]?.toDouble(),
        driverEarnings: json["driver_earnings"]?.toDouble(),
        cancellationCharges: json["cancellation_charges"]?.toDouble(),
        distance: json["distance"]?.toDouble(),
        duration: json["duration"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "fare": fare,
        "total": total,
        "vat": vat,
        "driver_earnings": driverEarnings,
        "cancellation_charges": cancellationCharges,
        "distance": distance,
        "duration": duration,
      };
}
