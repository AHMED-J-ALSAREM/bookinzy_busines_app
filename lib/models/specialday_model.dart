// To parse this JSON data, do
//
//     final specialdayModel = specialdayModelFromJson(jsonString);

import 'dart:convert';

import 'package:bookinzy/models/break_model.dart';
import 'package:intl/intl.dart';

SpecialdayModel specialdayModelFromJson(String str) =>
    SpecialdayModel.fromJson(json.decode(str));

String specialdayModelToJson(SpecialdayModel data) =>
    json.encode(data.toJson());

class SpecialdayModel {
  String? date;
  String? start;
  String? end;
  List<BreakModel>? breaks;

  SpecialdayModel({
    this.date,
    this.start,
    this.end,
    this.breaks,
  });

  factory SpecialdayModel.fromJson(Map<String, dynamic> json) =>
      SpecialdayModel(
       // date: json["date"],
        start: json["start"],
        end: json["end"],
        breaks: (json["breaks"] as List).map((e) => BreakModel(from: e.first.toString(),to:e.last.toString())).toList(),
      );

  Map<String, dynamic> toJson() => {
       // "date": date,
    "day_off":0,

    'start': start!=null?DateFormat("HH:mm").format(DateFormat("hh:mm a",'en').parse(start!)):'',
    'end': end!=null?DateFormat("HH:mm").format(DateFormat("hh:mm a",'en').parse(end!)):'',
        "breaks": breaks?.map((e) => [e.from!=null?DateFormat("HH:mm",'en').format(DateFormat("hh:mm a").parse(e.from!)):'',e.to!=null?DateFormat("HH:mm").format(DateFormat("hh:mm a").parse(e.to!)):'']).toList()??[],
      };
}
