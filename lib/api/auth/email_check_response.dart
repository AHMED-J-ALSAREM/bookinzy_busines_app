// To parse this JSON data, do
//
//     final checkEmailResponse = checkEmailResponseFromJson(jsonString);

import 'dart:convert';

CheckEmailResponse checkEmailResponseFromJson(String str) => CheckEmailResponse.fromJson(json.decode(str));

String checkEmailResponseToJson(CheckEmailResponse data) => json.encode(data.toJson());

class CheckEmailResponse {
  Token? token;
  int? code;

  CheckEmailResponse({
    this.token,
    this.code,
  });

  factory CheckEmailResponse.fromJson(Map<String, dynamic> json) => CheckEmailResponse(
    token: json["token"] == null ? null : Token.fromJson(json["token"]),
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "token": token?.toJson(),
    "code": code,
  };
}

class Token {
  int? id;
  String? userLogin;
  String? userNicename;
  String? userEmail;
  String? userUrl;
  DateTime? userRegistered;
  String? userActivationKey;
  int? userStatus;
  String? displayName;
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

  Token({
    this.id,
    this.userLogin,
    this.userNicename,
    this.userEmail,
    this.userUrl,
    this.userRegistered,
    this.userActivationKey,
    this.userStatus,
    this.displayName,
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

  factory Token.fromJson(Map<String, dynamic> json) => Token(
    id: json["ID"],
    userLogin: json["user_login"],
    userNicename: json["user_nicename"],
    userEmail: json["user_email"],
    userUrl: json["user_url"],
    userRegistered: json["user_registered"] == null ? null : DateTime.parse(json["user_registered"]),
    userActivationKey: json["user_activation_key"],
    userStatus: json["user_status"],
    displayName: json["display_name"],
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
    "ID": id,
    "user_login": userLogin,
    "user_nicename": userNicename,
    "user_email": userEmail,
    "user_url": userUrl,
    "user_registered": userRegistered?.toIso8601String(),
    "user_activation_key": userActivationKey,
    "user_status": userStatus,
    "display_name": displayName,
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
  bool? wpamAffiliate;
  List<dynamic>? cart;
  String? ip;
  D09C105Fa1282635E752651Aad4E9B58E515Fa545046F0Faf71F5A92Ef51516C? d09C105Fa1282635E752651Aad4E9B58E515Fa545046F0Faf71F5A92Ef51516C;

  ValueClass({
    this.bookneticSaasTenant,
    this.wpamAffiliate,
    this.cart,
    this.ip,
    this.d09C105Fa1282635E752651Aad4E9B58E515Fa545046F0Faf71F5A92Ef51516C,
  });

  factory ValueClass.fromJson(Map<String, dynamic> json) => ValueClass(
    bookneticSaasTenant: json["booknetic_saas_tenant"],
    wpamAffiliate: json["wpam_affiliate"],
    cart: json["cart"] == null ? [] : List<dynamic>.from(json["cart"]!.map((x) => x)),
    ip: json["ip"],
    d09C105Fa1282635E752651Aad4E9B58E515Fa545046F0Faf71F5A92Ef51516C: json["d09c105fa1282635e752651aad4e9b58e515fa545046f0faf71f5a92ef51516c"] == null ? null : D09C105Fa1282635E752651Aad4E9B58E515Fa545046F0Faf71F5A92Ef51516C.fromJson(json["d09c105fa1282635e752651aad4e9b58e515fa545046f0faf71f5a92ef51516c"]),
  );

  Map<String, dynamic> toJson() => {
    "booknetic_saas_tenant": bookneticSaasTenant,
    "wpam_affiliate": wpamAffiliate,
    "cart": cart == null ? [] : List<dynamic>.from(cart!.map((x) => x)),
    "ip": ip,
    "d09c105fa1282635e752651aad4e9b58e515fa545046f0faf71f5a92ef51516c": d09C105Fa1282635E752651Aad4E9B58E515Fa545046F0Faf71F5A92Ef51516C?.toJson(),
  };
}

class D09C105Fa1282635E752651Aad4E9B58E515Fa545046F0Faf71F5A92Ef51516C {
  int? expiration;
  String? ip;
  String? ua;
  int? login;

  D09C105Fa1282635E752651Aad4E9B58E515Fa545046F0Faf71F5A92Ef51516C({
    this.expiration,
    this.ip,
    this.ua,
    this.login,
  });

  factory D09C105Fa1282635E752651Aad4E9B58E515Fa545046F0Faf71F5A92Ef51516C.fromJson(Map<String, dynamic> json) => D09C105Fa1282635E752651Aad4E9B58E515Fa545046F0Faf71F5A92Ef51516C(
    expiration: json["expiration"],
    ip: json["ip"],
    ua: json["ua"],
    login: json["login"],
  );

  Map<String, dynamic> toJson() => {
    "expiration": expiration,
    "ip": ip,
    "ua": ua,
    "login": login,
  };
}
