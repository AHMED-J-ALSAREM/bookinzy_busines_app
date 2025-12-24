// To parse this JSON data, do
//
//     final appointmentPriceModel = appointmentPriceModelFromJson(jsonString);

import 'dart:convert';

AppointmentPriceModel appointmentPriceModelFromJson(String str) => AppointmentPriceModel.fromJson(json.decode(str));

String appointmentPriceModelToJson(AppointmentPriceModel data) => json.encode(data.toJson());

class AppointmentPriceModel {
  int id;
  int appointmentId;
  String uniqueKey;
  String price;
  int negativeOrPositive;

  AppointmentPriceModel({
    required this.id,
    required this.appointmentId,
    required this.uniqueKey,
    required this.price,
    required this.negativeOrPositive,
  });

  factory AppointmentPriceModel.fromJson(Map<String, dynamic> json) => AppointmentPriceModel(
    id: json["id"],
    appointmentId: json["appointment_id"],
    uniqueKey: json["unique_key"],
    price: json["price"],
    negativeOrPositive: json["negative_or_positive"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "appointment_id": appointmentId,
    "unique_key": uniqueKey,
    "price": price,
    "negative_or_positive": negativeOrPositive,
  };
}


/*{
"id": 134769,
"appointment_id": 56786,
"unique_key": "service_price",
"price": "5000.0000",
"negative_or_positive": 1
},
{
"id": 134770,
"appointment_id": 56786,
"unique_key": "service_extra",
"price": "200.0000",
"negative_or_positive": 1
},
{
"id": 134771,
"appointment_id": 56786,
"unique_key": "discount",
"price": "0.0000",
"negative_or_positive": -1
},
{
"id": 134772,
"appointment_id": 56786,
"unique_key": "tax-1",
"price": "520.0000",
"negative_or_positive": 1
}*/
