// To parse this JSON data, do
//
//     final registerResponse = registerResponseFromJson(jsonString);

import 'dart:convert';

RegisterResponse registerResponseFromJson(String str) => RegisterResponse.fromJson(json.decode(str));

String registerResponseToJson(RegisterResponse data) => json.encode(data.toJson());

class RegisterResponse {
  String? message;
  User? user;
  int? code;

  RegisterResponse({
    this.message,
    this.user,
    this.code,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) => RegisterResponse(
    message: json["message"],
    user: json["user"] == null ? null : User.fromJson(json["user"]),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "user": user?.toJson(),
    "code": code,
  };
}

class User {
  String? userLogin;
  String? userNicename;
  String? userEmail;
  String? userUrl;
  DateTime? userRegistered;
  String? userActivationKey;
  int? userStatus;
  String? displayName;
  int? id;
  String? login;
  String? email;
  String? slug;
  String? url;
  String? nickname;
  String? firstName;
  String? lastName;
  String? avatar;
  DateTime? createdAt;
  List<Meta>? meta;

  User({
    this.userLogin,
    this.userNicename,
    this.userEmail,
    this.userUrl,
    this.userRegistered,
    this.userActivationKey,
    this.userStatus,
    this.displayName,
    this.id,
    this.login,
    this.email,
    this.slug,
    this.url,
    this.nickname,
    this.firstName,
    this.lastName,
    this.avatar,
    this.createdAt,
    this.meta,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    userLogin: json["user_login"],
    userNicename: json["user_nicename"],
    userEmail: json["user_email"],
    userUrl: json["user_url"],
    userRegistered: json["user_registered"] == null ? null : DateTime.parse(json["user_registered"]),
    userActivationKey: json["user_activation_key"],
    userStatus: json["user_status"],
    displayName: json["display_name"],
    id: json["ID"],
    login: json["login"],
    email: json["email"],
    slug: json["slug"],
    url: json["url"],
    nickname: json["nickname"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    avatar: json["avatar"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    meta: json["meta"] == null ? [] : List<Meta>.from(json["meta"]!.map((x) => Meta.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "user_login": userLogin,
    "user_nicename": userNicename,
    "user_email": userEmail,
    "user_url": userUrl,
    "user_registered": userRegistered?.toIso8601String(),
    "user_activation_key": userActivationKey,
    "user_status": userStatus,
    "display_name": displayName,
    "ID": id,
    "login": login,
    "email": email,
    "slug": slug,
    "url": url,
    "nickname": nickname,
    "first_name": firstName,
    "last_name": lastName,
    "avatar": avatar,
    "created_at": createdAt?.toIso8601String(),
    "meta": meta == null ? [] : List<dynamic>.from(meta!.map((x) => x.toJson())),
  };
}

class Meta {
  int? umetaId;
  int? userId;
  String? metaKey;
  String? metaValue;
  dynamic value;

  Meta({
    this.umetaId,
    this.userId,
    this.metaKey,
    this.metaValue,
    this.value,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    umetaId: json["umeta_id"],
    userId: json["user_id"],
    metaKey: json["meta_key"],
    metaValue: json["meta_value"],
    value: json["value"],
  );

  Map<String, dynamic> toJson() => {
    "umeta_id": umetaId,
    "user_id": userId,
    "meta_key": metaKey,
    "meta_value": metaValue,
    "value": value,
  };
}

class ValueClass {
  bool? bookneticSaasTenant;

  ValueClass({
    this.bookneticSaasTenant,
  });

  factory ValueClass.fromJson(Map<String, dynamic> json) => ValueClass(
    bookneticSaasTenant: json["booknetic_saas_tenant"],
  );

  Map<String, dynamic> toJson() => {
    "booknetic_saas_tenant": bookneticSaasTenant,
  };
}
