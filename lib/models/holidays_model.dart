// To parse this JSON data, do
//
//     final holidayModel = holidayModelFromJson(jsonString);

import 'dart:convert';

HolidayModel holidayModelFromJson(String str) => HolidayModel.fromJson(json.decode(str));

String holidayModelToJson(HolidayModel data) => json.encode(data.toJson());

class HolidayModel {
  int id;
  DateTime date;
  int? serviceId;
  int? staffId;
  int? tenantId;

  HolidayModel({
    required this.id,
    required this.date,
    required this.serviceId,
    required this.staffId,
    required this.tenantId,
  });

  factory HolidayModel.fromJson(Map<String, dynamic> json) => HolidayModel(
    id: json["id"],
    date: DateTime.parse(json["date"]),
    serviceId: json["service_id"],
    staffId: json["staff_id"],
    tenantId: json["tenant_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "date": "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
    "service_id": serviceId,
    "staff_id": staffId,
    "tenant_id": tenantId,
  };
}
