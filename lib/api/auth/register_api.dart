
import 'dart:convert';

import 'package:bookinzy/models/user_model.dart';
import 'package:http/http.dart' as http;


Future<RegisterResponse?> registerApi({required String email,required String password,required String phone,required String country,required String fName,required String lName}) async {

  var headers = {
    'Authorization': 'Bearer {{token}}'
  };
  var request = http.MultipartRequest('POST', Uri.parse('https://dev.idara.beta.bookinzy.com/api/register'));
  request.fields.addAll({
    'user_email': email,
    'user_pass': password,
    'confirm_user_pass': password,
    'mobile': phone,
    'country': country,
    'first_name': fName,
    'last_name': lName
  });

  print(request.fields);
  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();

  print(response);
  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());


    return RegisterResponse.fromJson(resp);

  }
  else {
   return null;

  }

}



RegisterResponse registerResponseFromJson(String str) => RegisterResponse.fromJson(json.decode(str));

String registerResponseToJson(RegisterResponse data) => json.encode(data.toJson());

class RegisterResponse {
  String? message;
  BUser? user;
  String? userData;
  String? token;
  int? code;

  RegisterResponse({
    this.message,
    this.user,
    this.userData,
    this.token,
    this.code,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) => RegisterResponse(
    message: json["message"],
    user: json["user"] == null ? null : BUser.fromJson(json["user"]),
    userData: json["userData"],
    token: json["token"],
    code: json["code"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "user": user?.toJson(),
    "userData": userData,
    "token": token,
    "code": code,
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
