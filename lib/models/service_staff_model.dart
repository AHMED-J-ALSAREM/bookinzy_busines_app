// To parse this JSON data, do
//
//     final serviceStaffModel = serviceStaffModelFromJson(jsonString);

import 'dart:convert';

import 'package:flutter/cupertino.dart';

ServiceStaffModel serviceStaffModelFromJson(String str) => ServiceStaffModel.fromJson(json.decode(str));

String serviceStaffModelToJson(ServiceStaffModel data) => json.encode(data.toJson());

class ServiceStaffModel {
  int? id;
  int? serviceId;
  int? staffId;
  String? price;
  String depositType;
  String? deposit;
  TextEditingController priceController = TextEditingController();
  TextEditingController depositController = TextEditingController();

  ServiceStaffModel({
    this.id,
    this.serviceId,
    this.staffId,
    this.price,
    this.depositType = "percent",
    this.deposit,
  });

  factory ServiceStaffModel.fromJson(Map<String, dynamic> json) => ServiceStaffModel(
    id: json["id"],
    serviceId: json["service_id"],
    staffId: json["staff_id"],
    price: json["price"],
    depositType: (json["deposit_type"] != null) ? (["percent", "SAR"].contains(json["deposit_type"].toString()))?json["deposit_type"]:"percent":"percent",
    deposit: json["deposit"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "service_id": serviceId,
    "staff_id": staffId,
    "price": price,
    "deposit_type": depositType,
    "deposit": deposit,
  };
}
