// To parse this JSON data, do
//
//     final driverDocuments = driverDocumentsFromJson(jsonString);

import 'dart:convert';

DriverDocuments driverDocumentsFromJson(String str) =>
    DriverDocuments.fromJson(json.decode(str));

String driverDocumentsToJson(DriverDocuments data) =>
    json.encode(data.toJson());

class DriverDocuments {
  bool? success;
  List<Document>? documents;

  DriverDocuments({
    this.success,
    this.documents,
  });

  factory DriverDocuments.fromJson(Map<String, dynamic> json) =>
      DriverDocuments(
        success: json["success"],
        documents: json["documents"] == null
            ? []
            : List<Document>.from(
                json["documents"]!.map((x) => Document.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "documents": documents == null
            ? []
            : List<dynamic>.from(documents!.map((x) => x.toJson())),
      };
}

class Document {
  String? id;
  String? driverId;
  String? name;
  String? documentType;
  String? document;
  String? remarks;
  String? status;
  DateTime? expirationDate;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Document({
    this.id,
    this.driverId,
    this.name,
    this.documentType,
    this.document,
    this.remarks,
    this.status,
    this.expirationDate,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Document.fromJson(Map<String, dynamic> json) => Document(
        id: json["_id"],
        driverId: json["driver_id"],
        name: json["name"],
        documentType: json["document_type"],
        document: json["document"],
        remarks: json["remarks"],
        status: json["status"],
        expirationDate: json["expiration_date"] == null
            ? null
            : DateTime.parse(json["expiration_date"]),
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
        "driver_id": driverId,
        "name": name,
        "document_type": documentType,
        "document": document,
        "remarks": remarks,
        "status": status,
        "expiration_date": expirationDate?.toIso8601String(),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
