// To parse this JSON data, do
//
//     final fuelStationModel = fuelStationModelFromJson(jsonString);

import 'dart:convert';

FuelStationModel fuelStationModelFromJson(String str) =>
    FuelStationModel.fromJson(json.decode(str));

String fuelStationModelToJson(FuelStationModel data) =>
    json.encode(data.toJson());

class FuelStationModel {
  List<Place>? places;

  FuelStationModel({
    this.places,
  });

  factory FuelStationModel.fromJson(Map<String, dynamic> json) =>
      FuelStationModel(
        places: json["places"] == null
            ? []
            : List<Place>.from(json["places"]!.map((x) => Place.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "places": places == null
            ? []
            : List<dynamic>.from(places!.map((x) => x.toJson())),
      };
}

class Place {
  String? internationalPhoneNumber;
  Location? location;
  DisplayName? displayName;
  DisplayName? primaryTypeDisplayName;
  String? shortFormattedAddress;
  List<Photo>? photos;

  Place({
    this.internationalPhoneNumber,
    this.location,
    this.displayName,
    this.primaryTypeDisplayName,
    this.shortFormattedAddress,
    this.photos,
  });

  factory Place.fromJson(Map<String, dynamic> json) => Place(
        internationalPhoneNumber: json["internationalPhoneNumber"],
        location: json["location"] == null
            ? null
            : Location.fromJson(json["location"]),
        displayName: json["displayName"] == null
            ? null
            : DisplayName.fromJson(json["displayName"]),
        primaryTypeDisplayName: json["primaryTypeDisplayName"] == null
            ? null
            : DisplayName.fromJson(json["primaryTypeDisplayName"]),
        shortFormattedAddress: json["shortFormattedAddress"],
        photos: json["photos"] == null
            ? []
            : List<Photo>.from(json["photos"]!.map((x) => Photo.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "internationalPhoneNumber": internationalPhoneNumber,
        "location": location?.toJson(),
        "displayName": displayName?.toJson(),
        "primaryTypeDisplayName": primaryTypeDisplayName?.toJson(),
        "shortFormattedAddress": shortFormattedAddress,
        "photos": photos == null
            ? []
            : List<dynamic>.from(photos!.map((x) => x.toJson())),
      };
}

class DisplayName {
  String? text;
  LanguageCode? languageCode;

  DisplayName({
    this.text,
    this.languageCode,
  });

  factory DisplayName.fromJson(Map<String, dynamic> json) => DisplayName(
        text: json["text"],
        languageCode: languageCodeValues.map[json["languageCode"]]!,
      );

  Map<String, dynamic> toJson() => {
        "text": text,
        "languageCode": languageCodeValues.reverse[languageCode],
      };
}

enum LanguageCode { EN, EN_US }

final languageCodeValues =
    EnumValues({"en": LanguageCode.EN, "en-US": LanguageCode.EN_US});

class Location {
  double? latitude;
  double? longitude;

  Location({
    this.latitude,
    this.longitude,
  });

  factory Location.fromJson(Map<String, dynamic> json) => Location(
        latitude: json["latitude"]?.toDouble(),
        longitude: json["longitude"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
      };
}

class Photo {
  String? name;
  int? widthPx;
  int? heightPx;
  List<AuthorAttribution>? authorAttributions;
  String? flagContentUri;
  String? googleMapsUri;

  Photo({
    this.name,
    this.widthPx,
    this.heightPx,
    this.authorAttributions,
    this.flagContentUri,
    this.googleMapsUri,
  });

  factory Photo.fromJson(Map<String, dynamic> json) => Photo(
        name: json["name"],
        widthPx: json["widthPx"],
        heightPx: json["heightPx"],
        authorAttributions: json["authorAttributions"] == null
            ? []
            : List<AuthorAttribution>.from(json["authorAttributions"]!
                .map((x) => AuthorAttribution.fromJson(x))),
        flagContentUri: json["flagContentUri"],
        googleMapsUri: json["googleMapsUri"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "widthPx": widthPx,
        "heightPx": heightPx,
        "authorAttributions": authorAttributions == null
            ? []
            : List<dynamic>.from(authorAttributions!.map((x) => x.toJson())),
        "flagContentUri": flagContentUri,
        "googleMapsUri": googleMapsUri,
      };
}

class AuthorAttribution {
  String? displayName;
  String? uri;
  String? photoUri;

  AuthorAttribution({
    this.displayName,
    this.uri,
    this.photoUri,
  });

  factory AuthorAttribution.fromJson(Map<String, dynamic> json) =>
      AuthorAttribution(
        displayName: json["displayName"],
        uri: json["uri"],
        photoUri: json["photoUri"],
      );

  Map<String, dynamic> toJson() => {
        "displayName": displayName,
        "uri": uri,
        "photoUri": photoUri,
      };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
