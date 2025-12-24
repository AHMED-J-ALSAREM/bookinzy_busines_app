// To parse this JSON data, do
//
//     final serviceExtraModel = serviceExtraModelFromJson(jsonString);

import 'dart:convert';

ServiceExtraModel serviceExtraModelFromJson(String str) => ServiceExtraModel.fromJson(json.decode(str));

String serviceExtraModelToJson(ServiceExtraModel data) => json.encode(data.toJson());

class ServiceExtraModel {
  int? id;
  int? serviceId;
  String? name;
  String? image;
  String? price;
  int? duration;
  int? maxQuantity;
  int? isActive;
  int? hideDuration;
  int? hidePrice;
  int? minQuantity;
  String? notes;
  int? categoryId;
  int? tenantId;

  ServiceExtraModel({
    this.id,
    this.serviceId,
    this.name,
    this.image,
    this.price,
    this.duration,
    this.maxQuantity,
    this.isActive,
    this.hideDuration,
    this.hidePrice,
    this.minQuantity,
    this.notes,
    this.categoryId,
    this.tenantId,
  });

  factory ServiceExtraModel.fromJson(Map<String, dynamic> json) => ServiceExtraModel(
    id: json["id"],
    serviceId: json["service_id"],
    name: json["name"],
    image: json["image"],
    price: json["price"],
    duration: json["duration"],
    maxQuantity: json["max_quantity"],
    isActive: json["is_active"],
    hideDuration: json["hide_duration"],
    hidePrice: json["hide_price"],
    minQuantity: json["min_quantity"],
    notes: json["notes"],
    categoryId: json["category_id"],
    tenantId: json["tenant_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "service_id": serviceId,
    "name": name,
    "image": image,
    "price": price,
    "duration": duration,
    "max_quantity": maxQuantity,
    "is_active": isActive,
    "hide_duration": hideDuration,
    "hide_price": hidePrice,
    "min_quantity": minQuantity,
    "notes": notes,
    "category_id": categoryId,
    "tenant_id": tenantId,
  };
}
