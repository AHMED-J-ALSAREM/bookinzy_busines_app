// To parse this JSON data, do
//
//     final customerModel = customerModelFromJson(jsonString);

import 'dart:convert';

CustomerModel customerModelFromJson(String str) => CustomerModel.fromJson(json.decode(str));

String customerModelToJson(CustomerModel data) => json.encode(data.toJson());

class CustomerModel {
  int? id;
  int? userId;
  String? firstName;
  String? lastName;
  String? phoneNumber;
  String? email;
  String? password;
  dynamic birthdate;
  String? notes;
  String? profileImage;
  String? gender;
  int? tenantId;
  int? createdBy;
  dynamic createdAt;

  CustomerModel({
    required this.id,
    required this.userId,
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.email,
    required this.password,
    required this.birthdate,
    required this.notes,
    required this.profileImage,
    required this.gender,
    required this.tenantId,
    required this.createdBy,
    required this.createdAt,
  });

  factory CustomerModel.fromJson(Map<String, dynamic> json) => CustomerModel(
    id: json["id"],
    userId: json["user_id"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    phoneNumber: json["phone_number"],
    email: json["email"],
    password: json["password"],
    birthdate: json["birthdate"],
    notes: json["notes"],
    profileImage: json["profile_image"],
    gender: json["gender"],
    tenantId: json["tenant_id"],
    createdBy: json["created_by"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "first_name": firstName,
    "last_name": lastName,
    "phone_number": phoneNumber,
    "email": email,
    "password": password,
    "birthdate": birthdate,
    "notes": notes,
    "profile_image": profileImage,
    "gender": gender,
    "tenant_id": tenantId,
    "created_by": createdBy,
    "created_at": createdAt,
  };
}
