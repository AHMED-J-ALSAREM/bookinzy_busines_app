// To parse this JSON data, do
//
//     final locationModel = locationModelFromJson(jsonString);

import 'dart:convert';

LocationModel locationModelFromJson(String str) => LocationModel.fromJson(json.decode(str));

String locationModelToJson(LocationModel data) => json.encode(data.toJson());

class LocationModel {
  int? id;
  String? name;
  String image;
  String? address;
  String? phoneNumber;
  String? notes;
  String? latitude;
  String? longitude;
  String? isActive;
  int? tenantId;

  LocationModel({
    this.id,
    this.name,
    required this.image,
    this.address,
    this.phoneNumber,
    this.notes,
    this.latitude,
    this.longitude,
    this.isActive,
    this.tenantId,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) => LocationModel(
    id: json["id"],
    name: json["name"],
    image: json["image"]??"",
    address: json["address"],
    phoneNumber: json["phone_number"],
    notes: json["notes"],
    latitude: json["latitude"],
    longitude: json["longitude"],
    isActive: json["is_active"].toString(),
    tenantId: json["tenant_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "image": image,
    "address": address,
    "phone_number": phoneNumber,
    "notes": notes,
    "latitude": latitude,
    "longitude": longitude,
    "is_active": isActive,
    "tenant_id": tenantId,
  };
}
