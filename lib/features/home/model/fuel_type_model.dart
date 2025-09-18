// To parse this JSON data, do
//
//     final fuelTypeModel = fuelTypeModelFromJson(jsonString);

import 'dart:convert';

FuelTypeModel fuelTypeModelFromJson(String str) =>
    FuelTypeModel.fromJson(json.decode(str));

String fuelTypeModelToJson(FuelTypeModel data) => json.encode(data.toJson());

class FuelTypeModel {
  bool? success;
  List<String>? data;

  FuelTypeModel({
    this.success,
    this.data,
  });

  factory FuelTypeModel.fromJson(Map<String, dynamic> json) => FuelTypeModel(
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<String>.from(json["data"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x)),
      };
}
