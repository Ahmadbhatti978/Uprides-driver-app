// To parse this JSON data, do
//
//     final graphDataModel = graphDataModelFromJson(jsonString);

import 'dart:convert';

GraphDataModel graphDataModelFromJson(String str) =>
    GraphDataModel.fromJson(json.decode(str));

String graphDataModelToJson(GraphDataModel data) => json.encode(data.toJson());

class GraphDataModel {
  Data? data;

  GraphDataModel({
    this.data,
  });

  factory GraphDataModel.fromJson(Map<String, dynamic> json) => GraphDataModel(
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "data": data?.toJson(),
      };
}

class Data {
  List<String>? labels;
  List<double>? currentWeek;
  List<double>? previousWeek;
  List<double>? changePercent;

  Data({
    this.labels,
    this.currentWeek,
    this.previousWeek,
    this.changePercent,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        labels: json["labels"] == null
            ? []
            : List<String>.from(json["labels"].map((x) => x)),
        currentWeek: json["current_week"] == null
            ? []
            : List<double>.from(
                json["current_week"].map((x) => (x as num).toDouble())),
        previousWeek: json["previous_week"] == null
            ? []
            : List<double>.from(
                json["previous_week"].map((x) => (x as num).toDouble())),
        changePercent: json["change_percent"] == null
            ? []
            : List<double>.from(
                json["change_percent"].map((x) => (x as num).toDouble())),
      );

  Map<String, dynamic> toJson() => {
        "labels":
            labels == null ? [] : List<dynamic>.from(labels!.map((x) => x)),
        "current_week": currentWeek == null
            ? []
            : List<dynamic>.from(currentWeek!.map((x) => x)),
        "previous_week": previousWeek == null
            ? []
            : List<dynamic>.from(previousWeek!.map((x) => x)),
        "change_percent": changePercent == null
            ? []
            : List<dynamic>.from(changePercent!.map((x) => x)),
      };
}
