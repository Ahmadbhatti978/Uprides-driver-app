// To parse this JSON data, do
//
//     final listingsCityModel = listingsCityModelFromJson(jsonString);

import 'dart:convert';

ListingsCityModel listingsCityModelFromJson(String str) =>
    ListingsCityModel.fromJson(json.decode(str));

String listingsCityModelToJson(ListingsCityModel data) =>
    json.encode(data.toJson());

class ListingsCityModel {
  bool? success;
  String? message;
  List<String>? data;

  ListingsCityModel({
    this.success,
    this.message,
    this.data,
  });

  factory ListingsCityModel.fromJson(Map<String, dynamic> json) =>
      ListingsCityModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<String>.from(json["data"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x)),
      };
}
