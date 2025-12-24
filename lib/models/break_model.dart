// To parse this JSON data, do
//
//     final breakModel = breakModelFromJson(jsonString);

import 'dart:convert';

BreakModel breakModelFromJson(String str) => BreakModel.fromJson(json.decode(str));

String breakModelToJson(BreakModel data) => json.encode(data.toJson());

class BreakModel {
  String? from;
  String? to;

  BreakModel({
    this.from,
    this.to,
  });

  factory BreakModel.fromJson(Map<String, dynamic> json) => BreakModel(
    from: json["from"],
    to: json["to"],
  );

  Map<String, dynamic> toJson() => {
    "from": from,
    "to": to,
  };

  BreakModel copy() {
    return BreakModel(
      from: from,
      to: to,
    );
  }

}
