// To parse this JSON data, do
//
//     final serviceModel = serviceModelFromJson(jsonString);

import 'dart:convert';

ServiceModel serviceModelFromJson(String str) => ServiceModel.fromJson(json.decode(str));

String serviceModelToJson(ServiceModel data) => json.encode(data.toJson());

class ServiceModel {
  int? id;
  String? name;
  String? price;
  int? categoryId;
  dynamic isVisible;
  int? duration;
  int? timeslotLength;
  int? bufferBefore;
  int? bufferAfter;
  String? notes;
  dynamic image;
  int? isRecurring;
  String? fullPeriodType;
  int? fullPeriodValue;
  String? repeatType;
  String? recurringPaymentType;
  int? repeatFrequency;
  int? isFixTime;
  int? maxCapacity;
  dynamic color;
  String? depositType;
  String? deposit;
  int? isActive;
  int? hidePrice;
  int? hideDuration;
  int? tenantId;

  ServiceModel({
    this.id,
    this.name,
    this.price,
    this.categoryId,
    this.isVisible,
    this.duration,
    this.timeslotLength,
    this.bufferBefore,
    this.bufferAfter,
    this.notes,
    this.image,
    this.isRecurring,
    this.fullPeriodType,
    this.fullPeriodValue,
    this.repeatType,
    this.recurringPaymentType,
    this.repeatFrequency,
    this.isFixTime,
    this.maxCapacity,
    this.color,
    this.depositType,
    this.deposit,
    this.isActive,
    this.hidePrice,
    this.hideDuration,
    this.tenantId,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) => ServiceModel(
    id: json["id"],
    name: json["name"],
    price: json["price"],
    categoryId: json["category_id"],
    isVisible: json["is_visible"],
    duration: json["duration"],
    timeslotLength: json["timeslot_length"],
    bufferBefore: json["buffer_before"],
    bufferAfter: json["buffer_after"],
    notes: json["notes"],
    image: json["image"],
    isRecurring: json["is_recurring"],
    fullPeriodType: json["full_period_type"],
    fullPeriodValue: json["full_period_value"],
    repeatType: json["repeat_type"],
    recurringPaymentType: json["recurring_payment_type"],
    repeatFrequency: json["repeat_frequency"],
    isFixTime: json["is_fix_time"],
    maxCapacity: json["max_capacity"],
    color: json["color"],
    depositType: json["deposit_type"],
    deposit: json["deposit"],
    isActive: json["is_active"],
    hidePrice: json["hide_price"],
    hideDuration: json["hide_duration"],
    tenantId: json["tenant_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "price": price,
    "category_id": categoryId,
    "is_visible": isVisible,
    "duration": duration,
    "timeslot_length": timeslotLength,
    "buffer_before": bufferBefore,
    "buffer_after": bufferAfter,
    "notes": notes,
    "image": image,
    "is_recurring": isRecurring,
    "full_period_type": fullPeriodType,
    "full_period_value": fullPeriodValue,
    "repeat_type": repeatType,
    "recurring_payment_type": recurringPaymentType,
    "repeat_frequency": repeatFrequency,
    "is_fix_time": isFixTime,
    "max_capacity": maxCapacity,
    "color": color,
    "deposit_type": depositType,
    "deposit": deposit,
    "is_active": isActive,
    "hide_price": hidePrice,
    "hide_duration": hideDuration,
    "tenant_id": tenantId,
  };
}
