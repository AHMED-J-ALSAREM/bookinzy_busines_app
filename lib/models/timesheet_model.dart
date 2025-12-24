import 'dart:convert';

import '../setupguide/staffs/staff_timesheet_tab.dart';


List<TimesheetModel> timesheetModelFromJson(String str) => List<TimesheetModel>.from(json.decode(str).map((x) => TimesheetModel.fromJson(x)));

String timesheetModelToJson(List<TimesheetModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class TimesheetModel {
  int id;
  int? serviceId;
  int? staffId;
  List<ScheduleDay> days;
  int tenantId;

  TimesheetModel({
    required this.id,
    required this.serviceId,
    required this.staffId,
    required this.days,
    required this.tenantId,
  });

  factory TimesheetModel.fromJson(Map<String, dynamic> json) => TimesheetModel(
    id: json["id"],
    serviceId: json["service_id"],
    staffId: json["staff_id"],
    days: List<ScheduleDay>.from(json["timesheet"].map((x) => ScheduleDay.fromApiJson(x))),
    tenantId: json["tenant_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "service_id": serviceId,
    "staff_id": staffId,
    "timesheet": List<dynamic>.from(days.map((x) => x.toJson())),
    "tenant_id": tenantId,
  };
}