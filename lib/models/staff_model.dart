// To parse this JSON data, do
//
//     final staffModel = staffModelFromJson(jsonString);

import 'dart:convert';

StaffModel staffModelFromJson(String str) => StaffModel.fromJson(json.decode(str));

String staffModelToJson(StaffModel data) => json.encode(data.toJson());

class StaffModel {
  int? id;
  String? name;
  int? userId;
  String? email;
  String? phoneNumber;
  String? about;
  String profileImage;
  List<int>? locations;
  int? isActive;
  int? tenantId;
  String? profession;
  List<StaffServiceModel> services = [];


  StaffModel({
    this.id,
    this.name,
    this.userId,
    this.email,
    this.phoneNumber,
    this.about,
    required this.profileImage,
    this.locations,
    this.isActive,
    this.tenantId,
    this.profession,
    this.services = const[],
  });

  factory StaffModel.fromJson(Map<String, dynamic> json) => StaffModel(
    id: json["id"],
    name: json["name"],
    userId: json["user_id"],
    email: json["email"],
    phoneNumber: json["phone_number"],
    about: json["about"],
    profileImage: json["profile_image"]??"",
    locations: json["locations"] == null ? [] : List<int>.from(json["locations"]!.map((x) => x)),
    isActive: json["is_active"],
    tenantId: json["tenant_id"],
    profession: json["profession"],
    services: List<StaffServiceModel>.from(json["services"].map((x) => StaffServiceModel.fromJson(x))),


  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "user_id": userId,
    "email": email,
    "phone_number": phoneNumber,
    "about": about,
    "profile_image": profileImage,
    "locations": locations == null ? [] : List<dynamic>.from(locations!.map((x) => x)),
    "is_active": isActive,
    "tenant_id": tenantId,
    "profession": profession,
    "services": List<dynamic>.from(services.map((x) => x.toJson())),

  };
}
class StaffServiceModel {
  int serviceId;
  String serviceName;
  String price;
  String deposit;
  String depositType;

  StaffServiceModel({
    required this.serviceId,
    required this.serviceName,
    required this.price,
    required this.deposit,
    required this.depositType,
  });

  factory StaffServiceModel.fromJson(Map<String, dynamic> json) => StaffServiceModel(
    serviceId: json["service_id"],
    serviceName: json["service_name"],
    price: json["price"]??"",
    deposit: json["deposit"]??"",
    depositType: (json["deposit_type"] != null) ? (["percent", "SAR"].contains(json["deposit_type"].toString()))?json["deposit_type"]:"percent":"percent",
  );

  Map<String, dynamic> toJson() => {
    "service_id": serviceId,
    "service_name": serviceName,
    "price": price,
    "deposit": deposit,
    "deposit_type": depositType,
  };
}