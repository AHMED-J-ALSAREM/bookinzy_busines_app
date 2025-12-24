// To parse this JSON data, do
//
//     final appointmentModel = appointmentModelFromJson(jsonString);

import 'dart:convert';

AppointmentModel appointmentModelFromJson(String str) => AppointmentModel.fromJson(json.decode(str));

String appointmentModelToJson(AppointmentModel data) => json.encode(data.toJson());

class AppointmentModel {
  int? id;
  int? locationId;
  int? serviceId;
  int? staffId;
  int? startsAt;
  int? endsAt;
  int? busyFrom;
  int? busyTo;
  int? customerId;
  String? status;
  int? weight;
  String? paymentId;
  String? paymentMethod;
  String? paymentStatus;
  String? paidAmount;
  String? recurringId;
  String? note;
  String? locale;
  String? clientTimezone;
  String? createdAt;
  int? tenantId;

  AppointmentModel({
    this.id,
    this.locationId,
    this.serviceId,
    this.staffId,
    this.startsAt,
    this.endsAt,
    this.busyFrom,
    this.busyTo,
    this.customerId,
    this.status,
    this.weight,
    this.paymentId,
    this.paymentMethod,
    this.paymentStatus,
    this.paidAmount,
    this.recurringId,
    this.note,
    this.locale,
    this.clientTimezone,
    this.createdAt,
    this.tenantId,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) => AppointmentModel(
    id: json["id"],
    locationId: json["location_id"],
    serviceId: json["service_id"],
    staffId: json["staff_id"],
    startsAt: json["starts_at"],
    endsAt: json["ends_at"],
    busyFrom: json["busy_from"],
    busyTo: json["busy_to"],
    customerId: json["customer_id"],
    status: json["status"],
    weight: json["weight"],
    paymentId: json["payment_id"],
    paymentMethod: json["payment_method"],
    paymentStatus: json["payment_status"],
    paidAmount: json["paid_amount"],
    recurringId: json["recurring_id"],
    note: json["note"],
    locale: json["locale"],
    clientTimezone: json["client_timezone"],
    createdAt: json["created_at"],
    tenantId: json["tenant_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "location_id": locationId,
    "service_id": serviceId,
    "staff_id": staffId,
    "starts_at": startsAt,
    "ends_at": endsAt,
    "busy_from": busyFrom,
    "busy_to": busyTo,
    "customer_id": customerId,
    "status": status,
    "weight": weight,
    "payment_id": paymentId,
    "payment_method": paymentMethod,
    "payment_status": paymentStatus,
    "paid_amount": paidAmount,
    "recurring_id": recurringId,
    "note": note,
    "locale": locale,
    "client_timezone": clientTimezone,
    "created_at": createdAt,
    "tenant_id": tenantId,
  };
}
