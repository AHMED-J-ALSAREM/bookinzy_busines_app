// To parse this JSON data, do
//
//     final appointmentExtraModel = appointmentExtraModelFromJson(jsonString);

import 'dart:convert';

AppointmentExtraModel appointmentExtraModelFromJson(String str) => AppointmentExtraModel.fromJson(json.decode(str));

String appointmentExtraModelToJson(AppointmentExtraModel data) => json.encode(data.toJson());

class AppointmentExtraModel {
  int? id;
  int? appointmentId;
  int? extraId;
  int? quantity;
  String? price;
  int? duration;

  AppointmentExtraModel({
    this.id,
    this.appointmentId,
    this.extraId,
    this.quantity,
    this.price,
    this.duration,
  });

  factory AppointmentExtraModel.fromJson(Map<String, dynamic> json) => AppointmentExtraModel(
    id: json["id"],
    appointmentId: json["appointment_id"],
    extraId: json["extra_id"],
    quantity: json["quantity"],
    price: json["price"],
    duration: json["duration"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "appointment_id": appointmentId,
    "extra_id": extraId,
    "quantity": quantity,
    "price": price,
    "duration": duration,
  };
}
